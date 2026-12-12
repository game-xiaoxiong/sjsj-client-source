package func.signIn.nationday.panel
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.signIn.nationday.NationDay20140928Control;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   
   public class NationDay20140928HintView extends CommonWindow
   {
      
      private static const star_num:int = 6;
      
      public function NationDay20140928HintView()
      {
         super();
      }
      
      override protected function abs_initClassName() : void
      {
         resourceName = "SignActivityHint";
         mainViewClass = "SJ_SignActivity_Hint";
         m_isNeedUpdate = true;
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         m_mainView.x = 230;
         m_mainView.y = 130;
         _loc3_ = 1;
         while(_loc3_ <= 6)
         {
            _loc2_ = m_mainView["fla_mcStar" + _loc3_] as MovieClip;
            _loc2_.gotoAndStop(1);
            _loc3_++;
         }
         var _loc4_:F_absGrid = new F_absGrid(0,m_mainView["fla_mcItem"] as MovieClip);
         _loc4_.addOrUpdateIconByPropId(12058);
         var _loc1_:SimpleButton = m_mainView["fla_btnGet"] as SimpleButton;
         _loc1_.addEventListener("click",onGet);
      }
      
      private function onGet(param1:MouseEvent) : void
      {
         NationDay20140928Control.getInstance().requestGetStarReward();
      }
   }
}

