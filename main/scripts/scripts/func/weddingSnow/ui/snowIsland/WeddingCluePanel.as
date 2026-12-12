package func.weddingSnow.ui.snowIsland
{
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.clientClue.ClientClueConfigData;
   import func.clientClue.ClientClueConfigDataItem;
   import func.clientClue.ClientClueControl;
   import func.clientClue.ClientClueData;
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public class WeddingCluePanel extends CommonWindow
   {
      
      private var m_funcData:ClientClueData;
      
      private var m_txtStep:F_label;
      
      private var m_txtTip:F_label;
      
      private var m_bitmapHolder:ResetBitmap;
      
      private var m_btnGo:SimpleButton;
      
      private var m_dataItem:ClientClueConfigDataItem;
      
      public function WeddingCluePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtStep = new F_label(m_mainView["fla_txtStep"]);
         m_txtTip = new F_label(m_mainView["fla_txtTip"]);
         m_bitmapHolder = new ResetBitmap();
         m_mainView["fla_Holder"].addChild(m_bitmapHolder);
         m_btnGo = m_mainView["fla_btnGo"];
         m_btnGo.addEventListener("click",onGoClick);
         m_funcData = ClientClueControl.getInstance().funcData;
      }
      
      private function onGoClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_funcData.curIndex;
         var _loc3_:Object = m_funcData.showClueStatus[_loc2_];
         ClientClueControl.getInstance().openFindSisterPanel(m_dataItem.getFindConfig(_loc3_["step"]));
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SnowIsland";
         mainViewClass = "SnowIsland_ClueInfo_Mc";
         addResourceArr(["FindYourSister"]);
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
         var _loc1_:int = m_funcData.curIndex;
         var _loc3_:Object = m_funcData.showClueStatus[_loc1_];
         var _loc4_:int = int(_loc3_["id"]);
         m_dataItem = ClientClueConfigData.getInstance().getItem(_loc4_);
         var _loc2_:int = int(_loc3_["step"]);
         m_txtStep.text = StringUtil.format("第{0}个目标",_loc2_);
         m_txtTip.text = m_dataItem.geTips(_loc2_);
         m_bitmapHolder.getBitmapDataByStr(m_dataItem.getItemBitmap(_loc2_));
         if(m_dataItem.getFindConfig(_loc3_["step"]) == -1)
         {
            this.hide();
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         var _loc1_:int = m_funcData.curIndex;
         var _loc3_:Object = m_funcData.showClueStatus[_loc1_];
         var _loc4_:int = int(_loc3_["id"]);
         m_dataItem = ClientClueConfigData.getInstance().getItem(_loc4_);
         var _loc2_:int = int(_loc3_["step"]);
         m_txtStep.text = StringUtil.format("第{0}个目标",_loc2_);
         m_txtTip.text = m_dataItem.geTips(_loc2_);
         m_bitmapHolder.getBitmapDataByStr(m_dataItem.getItemBitmap(_loc2_));
      }
   }
}

