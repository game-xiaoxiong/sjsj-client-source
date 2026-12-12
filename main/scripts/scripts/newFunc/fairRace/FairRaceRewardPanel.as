package newFunc.fairRace
{
   import cfg.Global;
   import flash.display.MovieClip;
   
   public class FairRaceRewardPanel
   {
      
      private var m_mainView:MovieClip;
      
      private var m_scoreVec:Vector.<FairRaceTaskGrid>;
      
      private var m_weekVec:Vector.<FairRaceWeekGrid>;
      
      private var m_cfgList:Array;
      
      public function FairRaceRewardPanel(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         init();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_mainView.visible = param1;
      }
      
      private function init() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         m_scoreVec = new Vector.<FairRaceTaskGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            _scoreSlot = new FairRaceTaskGrid(_loc1_,m_mainView["fla_mcReward" + _loc1_]);
            m_scoreVec.push(_scoreSlot);
            _loc1_++;
         }
         m_weekVec = new Vector.<FairRaceWeekGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 1)
         {
            _weekSlot = new FairRaceWeekGrid(0,m_mainView["fla_mcRewardWeek" + _loc1_]);
            m_weekVec.push(_weekSlot);
            _loc1_++;
         }
         this.update();
      }
      
      public function update() : void
      {
         this.refreshData();
      }
      
      private function refreshData() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         while(_loc1_ < m_scoreVec.length)
         {
            m_scoreVec[_loc1_].setData();
            _loc1_++;
         }
         while(_loc2_ < m_weekVec.length)
         {
            m_weekVec[_loc2_].setData();
            _loc2_++;
         }
      }
      
      private function initCFG() : void
      {
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propBeastChest");
         m_cfgList = [];
         m_cfgList[1] = [];
         m_cfgList[2] = [];
         m_cfgList[3] = [];
         for each(var _loc1_:Object in _loc2_)
         {
            if(!(_loc1_ && !(_loc1_ is String)))
            {
               continue;
            }
            switch(int(_loc1_.Type) - 1)
            {
               case 0:
                  m_cfgList[1].push(_loc1_);
                  break;
               case 1:
                  m_cfgList[2].push(_loc1_);
                  break;
               case 2:
                  m_cfgList[3].push(_loc1_);
            }
         }
      }
   }
}

