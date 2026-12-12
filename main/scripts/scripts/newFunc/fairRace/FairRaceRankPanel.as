package newFunc.fairRace
{
   import cfg.Global;
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   
   public class FairRaceRankPanel extends CommonWindow
   {
      
      private var m_scoreVec:Vector.<FairRaceRankGrid>;
      
      private var m_mcTitle1:MovieClip;
      
      private var m_mcTitle2:MovieClip;
      
      private var m_mcTitle3:MovieClip;
      
      private var m_x:int = 600;
      
      private var m_y:int = 130;
      
      private var _scale:Number = 0.9;
      
      public function FairRaceRankPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_scoreVec = new Vector.<FairRaceRankGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 12)
         {
            m_scoreVec.push(new FairRaceRankGrid(m_mainView["fla_mcRank" + _loc1_],1));
            _loc1_++;
         }
         initUI();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "FairCompetition";
         mainViewClass = "SJ_FairCompetition_RankPanel";
      }
      
      private function initUI() : void
      {
         m_mcTitle1 = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_1014") as MovieClip;
         m_mcTitle2 = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_1015") as MovieClip;
         m_mcTitle3 = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_1016") as MovieClip;
         m_mcTitle1.x = m_x;
         m_mcTitle1.y = m_y;
         m_mcTitle2.x = m_x;
         m_mcTitle2.y = m_y + 130;
         m_mcTitle3.x = m_x;
         m_mcTitle3.y = m_y + 280;
         m_mcTitle1.scaleX = _scale;
         m_mcTitle1.scaleY = _scale;
         m_mcTitle2.scaleX = _scale;
         m_mcTitle2.scaleY = _scale;
         m_mcTitle3.scaleX = _scale;
         m_mcTitle3.scaleY = _scale;
         m_mainView.addChild(m_mcTitle1);
         m_mainView.addChild(m_mcTitle2);
         m_mainView.addChild(m_mcTitle3);
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = FairRaceControl.getInstance().rankList;
         _loc2_ = 0;
         while(_loc2_ < 12)
         {
            m_scoreVec[_loc2_].setData(_loc1_[_loc2_],_loc2_ + 1);
            _loc2_++;
         }
      }
   }
}

