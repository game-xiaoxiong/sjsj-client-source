package newFunc.scorpion
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.ZhouYuActivity.ZhouYuActivityControl;
   import func.sportGameThird.SportGameThirdControl;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   
   public class scorpionPanel extends CommonWindow
   {
      
      private var rewardList:Vector.<SimpleButton>;
      
      private var m_redPoint:MovieClip;
      
      private var m_mcTips1:MovieClip;
      
      public function scorpionPanel(param1:MovieClip = null)
      {
         super(param1);
         exclusiveType = 1;
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         rewardList = new Vector.<SimpleButton>();
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            rewardList.push(m_mainView["fla_btn" + _loc1_]);
            rewardList[_loc1_].addEventListener("click",onItemClick);
            _loc1_++;
         }
         m_redPoint = m_mainView["fla_mcRedPoint"];
         m_redPoint.visible = false;
         m_mcTips1 = m_mainView["fla_mcTips1"];
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ScorpionPanel";
         mainViewClass = "SJ_ScorpionPanel_MC";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         updateData();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         updateData();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         updateData();
      }
      
      private function onItemClick(param1:MouseEvent) : void
      {
         var _loc2_:int = rewardList.indexOf(SimpleButton(param1.currentTarget));
         trace("_index",_loc2_);
         switch(_loc2_)
         {
            case 0:
               AdventureMapContorl.getInstance().openToPass(182032);
               this.hide();
               break;
            case 1:
               AdventureMapContorl.getInstance().openToPass(182022);
               this.hide();
               break;
            case 2:
               AdventureMapContorl.getInstance().openToPass(200901);
               this.hide();
               break;
            case 3:
               SportGameThirdControl.getInstance().openPanel(5);
               this.hide();
               break;
            case 4:
               ZhouYuActivityControl.getInstance().showPage(2);
               ZhouYuActivityControl.getInstance().openPanel();
               break;
            case 5:
               scorpionControl.getInstance().openPutSoulPanel();
               break;
            case 6:
               ZhouYuActivityControl.getInstance().showPage(1);
               ZhouYuActivityControl.getInstance().openPanel();
         }
      }
      
      public function updateData() : void
      {
         if(!m_mainView)
         {
            return;
         }
      }
   }
}

