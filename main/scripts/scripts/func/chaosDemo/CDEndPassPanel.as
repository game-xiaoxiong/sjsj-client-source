package func.chaosDemo
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.desperatePass.DesperateTeamItem;
   import ui.commonComponent.CommonWindow;
   import utils.DateManage;
   
   public class CDEndPassPanel extends CommonWindow
   {
      
      private var m_itemVec:Vector.<DesperateTeamItem>;
      
      private var m_txtTime:TextField;
      
      private var m_txtScore:TextField;
      
      private var m_isNew:MovieClip;
      
      private var m_data:Array;
      
      public function CDEndPassPanel()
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
            m_itemVec.push(new DesperateTeamItem(m_mainView["fla_mcItem" + _loc2_],_loc2_ + 1,6));
            _loc2_++;
         }
         m_txtTime = m_mainView["fla_txtPassTime"];
         m_txtScore = m_mainView["fla_txtTotalDmg"];
         m_isNew = m_mainView["fla_mcNew"];
         m_isNew.visible = false;
      }
      
      public function update() : void
      {
         var _loc2_:Array = null;
         var _loc1_:int = 0;
         if(m_mainView)
         {
            m_data = ChaosDemoControl.getInstance().m_resultList;
            m_isNew.visible = m_data[1];
            m_txtTime.text = DateManage.getInstance().getTimeEnd(m_data[2]);
            m_txtScore.text = ChaosDemoControl.getInstance().formatWanStr(String(m_data[3]));
            _loc2_ = ChaosDemoControl.getInstance().m_resultPlayerInfo;
            _loc1_ = 0;
            while(_loc1_ < 3)
            {
               m_itemVec[_loc1_].updateEnd(_loc2_[_loc1_],0,0);
               _loc1_++;
            }
            if(_loc2_.length <= 1)
            {
               m_itemVec[0].setPosition(489);
            }
            if(_loc2_.length == 2)
            {
               m_itemVec[0].setPosition(395);
               m_itemVec[1].setPosition(624);
            }
            if(_loc2_.length == 3)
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
         resourceName = "ChaosDemoPanel";
         mainViewClass = "SJ_ChaosDemo_PassEnd";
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

