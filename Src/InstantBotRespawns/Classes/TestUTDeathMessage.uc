class TestUTDeathMessage extends UTDeathMessage;


static function ClientReceive(
	PlayerController P,
	optional int Switch,
	optional PlayerReplicationInfo RelatedPRI_1,
	optional PlayerReplicationInfo RelatedPRI_2,
	optional Object OptionalObject
	)
{


	//reset multi kills on player death by another player
	if(RelatedPRI_2 != None){
	
	
		UTPlayerReplicationInfo(RelatedPRI_2).MultiKillLevel = -1;
		UTPlayerReplicationInfo(RelatedPRI_2).LastKillTime = -5;
		//return;
	}


	Super.ClientReceive(P,
	Switch,
	RelatedPRI_1,
	RelatedPRI_2,
	OptionalObject);
	
}

defaultproperties
{
	MessageArea=1
	DrawColor=(R=255,G=0,B=0,A=255)
    bIsSpecial=false
	bNoConsoleDeathMessages=false
}
