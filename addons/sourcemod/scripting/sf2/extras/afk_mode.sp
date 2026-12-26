#if defined _sf2_afk_mode_included
 #endinput
#endif
#define _sf2_afk_mode_included

#pragma semicolon 1

static float g_AfkAtGameTime[MAXTF2PLAYERS];
static float g_AfkNextText[MAXTF2PLAYERS];

void AFK_SetTime(int client, bool reset = true)
{
	g_AfkNextText[client] = 0.0;
	if (g_AfkAtGameTime[client] != 0.0 && g_AfkAtGameTime[client] < GetGameTime())
	{
		g_PlayerNoPoints[client] = false;
		PrintCenterText(client, "");
	}

	if (g_PlayerNoPoints[client] || g_AdminNoPoints[client])
	{
		// Player already has their points disabled
		g_AfkAtGameTime[client] = 0.0;
	}
	else if (!reset || !g_PlayerAFKTimeConVar.BoolValue)
	{
		g_AfkAtGameTime[client] = 0.0;
	}
	else
	{
		g_AfkAtGameTime[client] = GetGameTime() + g_PlayerAFKTimeConVar.FloatValue;
	}
}

void AFK_SetAFK(int client)
{
	g_PlayerNoPoints[client] = true;
	g_AfkAtGameTime[client] = 1.0;
	g_AfkNextText[client] = 0.0;
}

/** Whether the player is away now and reads the away text in the centre of the screen. */
bool AFK_IsAway(int client)
{
	return g_AfkAtGameTime[client] != 0.0 && g_AfkAtGameTime[client] < GetGameTime();
}

void AFK_CheckTime(int client)
{
	if (AFK_IsAway(client))
	{
		g_PlayerNoPoints[client] = true;

		// Runs on every tick of the player: the text stays on the screen for longer than a second, and a bot reads none.
		if (g_AfkNextText[client] <= GetGameTime() && !IsFakeClient(client))
		{
			g_AfkNextText[client] = GetGameTime() + 1.0;
			PrintCenterText(client, "%T", "SF2 AFK Status", client);
		}
	}
}