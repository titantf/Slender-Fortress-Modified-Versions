#if defined _sf2_mapprops_included
 #endinput
#endif
#define _sf2_mapprops_included

#pragma semicolon 1

// Some maps came without a file of their own. A prop whose model is not in the map, the game or on the server shows
// players an ERROR sign, so it is not drawn. A wall texture that is missing comes from the download server.

#define SF2_MAP_PINK_TEXTURE "materials/freak_fortress_2/alicedoll/pink.vmt"

// The models this map names and nobody has. Null on a whole map, then a round start does nothing extra.
static StringMap g_MissingModels;

void MapProps_Start()
{
	MapProps_Stop();

	char map[PLATFORM_MAX_PATH];
	GetCurrentMap(map, sizeof(map));
	if (StrContains(map, "slender_turbine_lz", false) != -1 || StrContains(map, "slender_assault", false) != -1)
	{
		AddFileToDownloadsTable(SF2_MAP_PINK_TEXTURE);
	}

	StringMap seen = new StringMap();
	char model[PLATFORM_MAX_PATH];
	int ent = -1;
	while ((ent = FindEntityByClassname(ent, "prop_dynamic*")) != -1)
	{
		if (!MapProps_GetModel(ent, model, sizeof(model)))
		{
			continue;
		}
		if (seen.SetValue(model, true, false) && !FileExists(model, true))
		{
			if (g_MissingModels == null)
			{
				g_MissingModels = new StringMap();
			}
			g_MissingModels.SetValue(model, true);
			LogMessage("%s has no file for the model %s, its props are not drawn", map, model);
		}
		MapProps_Hide(ent);
	}
	delete seen;
}

void MapProps_Stop()
{
	delete g_MissingModels;
}

// Each round start makes the props of the map again.
void MapProps_OnEntityCreated(int ent, const char[] classname)
{
	if (g_MissingModels != null && strncmp(classname, "prop_dynamic", 12) == 0)
	{
		SDKHook(ent, SDKHook_SpawnPost, MapProps_Hide);
	}
}

static void MapProps_Hide(int ent)
{
	char model[PLATFORM_MAX_PATH];
	bool missing;
	if (g_MissingModels != null && MapProps_GetModel(ent, model, sizeof(model)) && g_MissingModels.GetValue(model, missing))
	{
		AcceptEntityInput(ent, "TurnOff");
	}
}

// Only props of the map itself have a Hammer id, a boss or another plugin's prop has none.
static bool MapProps_GetModel(int ent, char[] model, int length)
{
	if (GetEntProp(ent, Prop_Data, "m_iHammerID") == 0)
	{
		return false;
	}
	GetEntPropString(ent, Prop_Data, "m_ModelName", model, length);
	ReplaceString(model, length, "\\", "/");
	for (int i = 0; model[i] != '\0'; i++)
	{
		model[i] = CharToLower(model[i]);
	}
	int end = strlen(model) - 4;
	return end > 0 && strcmp(model[end], ".mdl") == 0;
}
