#if defined _sf2_bot_pages_included
 #endinput
#endif
#define _sf2_bot_pages_included

#pragma semicolon 1

// How many pages the bots may take (titantf/titan#7068). While a person is in the round, all bots together get a part of
// the pages and never the last one. With nobody but bots left there is no limit, so a round can always be won.

native bool Titan_IsAutoplaying(int client); // titan-autoplay plays for a player who is away; optional

static int g_BotPages;
static bool g_BotPagesToldLimit;
static float g_BotPagesRoundStart;

void BotPages_OnRoundStart()
{
	g_BotPages = 0;
	g_BotPagesToldLimit = false;
	g_BotPagesRoundStart = GetGameTime();
}

/** A bot, or a player who is away while a bot plays for them. */
static bool BotPages_IsBot(int client)
{
	return IsFakeClient(client)
		|| (GetFeatureStatus(FeatureType_Native, "Titan_IsAutoplaying") == FeatureStatus_Available && Titan_IsAutoplaying(client));
}

/** Whether somebody who is no bot can still take pages in this round. */
static bool BotPages_IsPersonIn()
{
	for (int i = 1; i <= MaxClients; i++)
	{
		if (IsClientInGame(i) && !g_PlayerEliminated[i] && !DidClientEscape(i) && !BotPages_IsBot(i))
		{
			return true;
		}
	}
	return false;
}

/** May this client take a page now? Only a bot can get a no. */
bool BotPages_MayTake(int client)
{
	float share = g_BotPageShareConVar.FloatValue;
	if (share >= 1.0 || g_PageMax <= 0 || !BotPages_IsBot(client) || !BotPages_IsPersonIn())
	{
		return true;
	}
	int most = RoundToFloor(float(g_PageMax) * share);
	if (g_BotPages < most && g_PageCount + 1 < g_PageMax)
	{
		return true;
	}
	if (!g_BotPagesToldLimit)
	{
		g_BotPagesToldLimit = true;
		LogSF2Message("Bots leave the other pages to the players: %d of %d pages taken, %d by bots, who may take %d",
			g_PageCount, g_PageMax, g_BotPages, most);
	}
	return false;
}

/** After a page was taken. */
void BotPages_OnTaken(int client)
{
	if (!BotPages_IsBot(client))
	{
		return;
	}
	g_BotPages++;
	LogSF2Message("Bot %N took a page after %.0f seconds: %d of %d pages taken, %d by bots",
		client, GetGameTime() - g_BotPagesRoundStart, g_PageCount, g_PageMax, g_BotPages);
}
