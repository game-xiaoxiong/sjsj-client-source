package ui.room
{
   import data.PlayerData;
   import flash.display.MovieClip;
   import ui.base.NewTitleWindows;
   import utils.HashMap;
   
   public class RoomLoadingPanel extends NewTitleWindows
   {
      
      private var m_mcContent:MovieClip;
      
      private var m_playerArr:Array;
      
      private var m_playerList:HashMap;
      
      private var m_count:int;
      
      private var m_enemyCount:int;
      
      public function RoomLoadingPanel(param1:MovieClip)
      {
         super();
         if(!param1)
         {
            throw new Error("不能用空内容来生房间loading面板");
         }
         this.layer = 8;
         this.m_playerList = new HashMap();
         this.m_mcContent = param1;
         this.getName();
         this.addElement(this.m_mcContent);
         this.setActualSize(1000,560);
         this.m_mcContent.x = 15;
         this.m_mcContent.y = 30;
         this.move(0,0);
         this.moveable = false;
      }
      
      public function getName() : void
      {
         this.m_playerArr = [new LoadingPlayerItem(m_mcContent.fla_mcLoadingPlayerItem0,1),new LoadingPlayerItem(m_mcContent.fla_mcLoadingPlayerItem1,2),new LoadingPlayerItem(m_mcContent.fla_mcLoadingPlayerItem2,3),new LoadingPlayerItem(m_mcContent.fla_mcLoadingPlayerItem3,4)];
      }
      
      public function close() : void
      {
         super.windowClose();
      }
      
      public function addPlayer(param1:PlayerData, param2:int = 0) : void
      {
         switch(param2)
         {
            case 0:
               if(this.m_count >= 2)
               {
                  throw new Error("RoomLoading图己方人数已经达到上限，无法再增加");
               }
               (this.m_playerArr[this.m_count] as LoadingPlayerItem).playerData = param1;
               m_playerList.put(param1.id,this.m_count);
               this.m_count++;
               break;
            case 1:
               if(this.m_enemyCount >= 2)
               {
                  throw new Error("RoomLoading图己方人数已经达到上限，无法再增加");
               }
               (this.m_playerArr[3 - this.m_enemyCount] as LoadingPlayerItem).playerData = param1;
               m_playerList.put(param1.id,3 - this.m_enemyCount);
               this.m_enemyCount++;
               break;
            default:
               throw new Error("RoomLoading图中加入不可知的类型");
         }
      }
      
      public function playerLinkComplete(param1:int) : void
      {
         var _loc2_:int = 0;
         if(m_playerList.containsKey(param1))
         {
            _loc2_ = int(m_playerList.getValue(param1));
            (this.m_playerArr[_loc2_] as LoadingPlayerItem).loadComplete();
         }
      }
      
      public function playerLoadProgress(param1:int, param2:Number) : void
      {
         var _loc3_:int = 0;
         if(m_playerList.containsKey(param1))
         {
            _loc3_ = int(m_playerList.getValue(param1));
            (this.m_playerArr[_loc3_] as LoadingPlayerItem).setLoadProgress(param2);
         }
      }
      
      public function playerLoadComplete(param1:int) : void
      {
         var _loc2_:int = 0;
         if(m_playerList.containsKey(param1))
         {
            _loc2_ = int(m_playerList.getValue(param1));
            (this.m_playerArr[_loc2_] as LoadingPlayerItem).loadComplete();
         }
      }
      
      public function clearPlayer() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            (this.m_playerArr[_loc1_] as LoadingPlayerItem).playerData = null;
            _loc1_++;
         }
         this.m_count = 0;
         this.m_enemyCount = 0;
      }
   }
}

