class InstantBotRespawns extends UTMutator; 

function PostBeginPlay()
{

    super.PostBeginPlay();
	
    if (WorldInfo.Game != None)
    {

        WorldInfo.Game.DeathMessageClass = None;
		WorldInfo.Game.DeathMessageClass = class'TestUTDeathMessage';
    }
}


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