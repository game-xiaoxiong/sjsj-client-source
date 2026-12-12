package func.weddingSnow.ui.snowIsland
{
   import control.load.ResetBitmap;
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.clientClue.ClientClueConfigData;
   import func.clientClue.ClientClueConfigDataItem;
   import func.clientClue.ClientClueControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   
   public class WeddingClueSuccessPanel extends CommonWindow
   {
      
      private var m_grid:F_absGrid;
      
      private var m_resetBitmap:ResetBitmap;
      
      private var m_btnConfirm:SimpleButton;
      
      public function WeddingClueSuccessPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_resetBitmap = new ResetBitmap();
         m_grid = new F_absGrid(0,m_mainView["fla_gridReward"]);
         m_mainView["fla_gridHun"]["fla_mcIconHolder"].addChild(m_resetBitmap);
         m_btnConfirm = m_mainView["fla_btn"];
         m_btnConfirm.addEventListener("click",onMouse);
      }
      
      private function onMouse(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SnowIsland";
         mainViewClass = "SnowIsland_ClueSuccess_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         super.updateWhenShow();
         var _loc1_:int = ClientClueControl.getInstance().curRewardClue;
         var _loc4_:ClientClueConfigDataItem = ClientClueConfigData.getInstance().getItem(_loc1_);
         if(_loc4_ && _loc4_.itemGift > 0)
         {
            m_resetBitmap.getBitmapDataByStr("FindYourSister_Gift" + _loc4_.itemGift);
            m_grid.addOrUpdateIcon(_loc4_.rewardVec[0]);
         }
         else if(_loc4_)
         {
            this.hide();
            _loc3_ = "恭喜获得以下奖品";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",3);
            _loc2_.yesLabel = "确认";
            _loc2_.pustProp(_loc4_.rewardVec[0]);
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else
         {
            this.hide();
         }
         ClientClueControl.getInstance().curRewardClue = -1;
      }
   }
}

