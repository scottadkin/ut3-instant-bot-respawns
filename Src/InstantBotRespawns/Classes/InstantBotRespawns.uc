class InstantBotRespawns extends UTMutator; 




function tick(float DeltaTime){

	local UTBot B;

	foreach AllActors(class'UTBot', B)
	{	
		if(B.PlayerReplicationInfo != None){

			if(B.isInState('Dead')){
				WorldInfo.Game.RestartPlayer(B);
			}
		}
	}
}


DefaultProperties
{
} 