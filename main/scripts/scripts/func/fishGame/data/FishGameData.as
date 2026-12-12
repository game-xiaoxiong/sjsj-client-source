package func.fishGame.data
{
   import func.fishGame.ui.FishItem;
   import ui.prompt.PromptControl;
   
   public class FishGameData
   {
      
      public static const PLAYING:int = 1;
      
      public static const OVER:int = 2;
      
      public static const PAUSE:int = 3;
      
      private var m_gameStatus:int;
      
      private var m_gameTimed:int;
      
      private var m_score:int;
      
      private var m_justCatchedFish:FishItem;
      
      private var m_hitX:Number = 0;
      
      private var m_hitY:Number = 0;
      
      private var m_currentPass:int = -1;
      
      private var m_passConfigItem:PassConfigDataItem;
      
      private var m_currentTickCount:int;
      
      private var m_thisPassScore:int;
      
      private var m_checkScore:String;
      
      public function FishGameData()
      {
         super();
         this.thisPassScore = 0;
      }
      
      public function get thisPassScore() : int
      {
         if(m_checkScore != String(m_thisPassScore / 4399))
         {
            PromptControl.getInstance().debugText("改你妹的内存啊");
            m_thisPassScore = Number(m_checkScore) * 4399;
         }
         return m_thisPassScore;
      }
      
      public function set thisPassScore(param1:int) : void
      {
         m_checkScore = String(param1 / 4399);
         m_thisPassScore = param1;
      }
      
      public function get gameTimed() : int
      {
         return m_gameTimed;
      }
      
      public function set gameTimed(param1:int) : void
      {
         m_gameTimed = param1;
      }
      
      public function get currentTickCount() : int
      {
         return m_currentTickCount;
      }
      
      public function set currentTickCount(param1:int) : void
      {
         m_currentTickCount = param1;
      }
      
      public function get passConfigItem() : PassConfigDataItem
      {
         return m_passConfigItem;
      }
      
      public function get gameStatus() : int
      {
         return m_gameStatus;
      }
      
      public function set gameStatus(param1:int) : void
      {
         m_gameStatus = param1;
      }
      
      public function get currentPass() : int
      {
         return m_currentPass;
      }
      
      public function set currentPass(param1:int) : void
      {
         if(m_currentPass == param1)
         {
            return;
         }
         m_currentPass = param1;
         if(m_currentPass != 0)
         {
            m_passConfigItem = PassConfigData.getInstance().getItem(m_currentPass);
            m_currentTickCount = m_passConfigItem.time;
         }
      }
      
      public function get hitY() : Number
      {
         return m_hitY;
      }
      
      public function set hitY(param1:Number) : void
      {
         m_hitY = param1;
      }
      
      public function get hitX() : Number
      {
         return m_hitX;
      }
      
      public function set hitX(param1:Number) : void
      {
         m_hitX = param1;
      }
      
      public function get score() : int
      {
         return m_score;
      }
      
      public function set score(param1:int) : void
      {
         m_score = param1;
      }
      
      public function get justCatchedFish() : FishItem
      {
         return m_justCatchedFish;
      }
      
      public function set justCatchedFish(param1:FishItem) : void
      {
         m_justCatchedFish = param1;
      }
   }
}

