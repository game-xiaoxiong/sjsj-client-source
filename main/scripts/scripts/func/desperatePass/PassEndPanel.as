package func.desperatePass
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import utils.DateManage;
   
   public class PassEndPanel extends CommonWindow
   {
      
      private var m_itemVec:Vector.<DesperateTeamItem>;
      
      private var m_txtTime:TextField;
      
      private var m_txtKillCount:TextField;
      
      private var m_txtScore:TextField;
      
      private var m_mcEndType:MovieClip;
      
      private var m_mcScoreType:MovieClip;
      
      private var m_data:Array;
      
      public function PassEndPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_itemVec = new Vector.<DesperateTeamItem>();
         var _loc1_:MovieClip = new MovieClip();
         _loc1_.graphics.beginFill(0,0.6);
         _loc1_.graphics.drawRect(0,0,1000,560);
         _loc1_.graphics.endFill();
         _loc1_.x = 0;
         _loc1_.y = 0;
         m_mainView.addChildAt(_loc1_,0);
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            m_itemVec.push(new DesperateTeamItem(m_mainView["fla_mcItem" + _loc2_],_loc2_ + 1,4));
            _loc2_++;
         }
         m_txtTime = m_mainView["fla_txtPassTime"];
         m_txtKillCount = m_mainView["fla_txtKillCount"];
         m_txtScore = m_mainView["fla_txtPassScore"];
         m_mcEndType = m_mainView["fla_mxPassType"];
         m_mcEndType.gotoAndStop(1);
         m_mcScoreType = m_mainView["fla_mxScoreType"];
         m_mcScoreType.gotoAndStop(1);
      }
      
      public function update() : void
      {
         var _loc7_:Array = null;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         if(m_mainView)
         {
            m_data = DesperatePassControl.getInstance().m_resultList;
            m_mcEndType.gotoAndStop(m_data[0] + 1);
            m_mcScoreType.gotoAndStop(m_data[0] + 1);
            m_txtTime.text = DateManage.getInstance().getTimeEnd(m_data[1]);
            m_txtKillCount.text = m_data[2];
            m_txtScore.text = m_data[3];
            _loc7_ = DesperatePassControl.getInstance().m_resultPlayerInfo;
            _loc4_ = 0;
            while(_loc4_ < _loc7_.length)
            {
               if(_loc5_ <= _loc7_[_loc4_][3])
               {
                  _loc5_ = int(_loc7_[_loc4_][3]);
                  _loc1_ = int(_loc7_[_loc4_][0]);
               }
               if(_loc2_ <= _loc7_[_loc4_][1])
               {
                  _loc2_ = int(_loc7_[_loc4_][1]);
                  _loc6_ = int(_loc7_[_loc4_][0]);
               }
               _loc4_++;
            }
            _loc3_ = 0;
            while(_loc3_ < 3)
            {
               m_itemVec[_loc3_].updateEnd(_loc7_[_loc3_],_loc1_,_loc6_);
               _loc3_++;
            }
            if(_loc7_.length <= 1)
            {
               m_itemVec[0].setPosition(489);
            }
            if(_loc7_.length == 2)
            {
               m_itemVec[0].setPosition(395);
               m_itemVec[1].setPosition(624);
            }
            if(_loc7_.length == 3)
            {
               m_itemVec[0].setPosition(242);
               m_itemVec[1].setPosition(489);
               m_itemVec[2].setPosition(736);
            }
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DesperatePassPanel";
         mainViewClass = "SJ_DesperatePass_PassEnd";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         this.update();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         this.update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         this.update();
      }
   }
}

