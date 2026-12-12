package control.translateAttr
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.handBook.chooseSoul.ChooseSoulPanel;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   
   public class TranslateAttrPanel extends CommonWindow
   {
      
      private var m_mcTitle:MovieClip;
      
      private var m_gridOld:F_absGrid;
      
      private var m_gridNew:F_absGrid;
      
      private var m_gridItem:F_absGrid;
      
      private var m_btnStart:SimpleButton;
      
      private var m_oldProp:PropBaseData;
      
      private var m_newProp:PropBaseData;
      
      private var m_currentDataItem:TranslateAttrConfigDataItem;
      
      public function TranslateAttrPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcTitle = m_mainView["fla_mcTitle"];
         m_gridItem = new F_absGrid(0,m_mainView["fla_gridItem"]);
         m_gridNew = new F_absGrid(0,m_mainView["fla_gridNew"]);
         m_gridOld = new F_absGrid(0,m_mainView["fla_gridOld"]);
         m_gridNew.buttonMode = true;
         m_gridNew.addEventListener("click",onGridNew);
         m_gridOld.buttonMode = true;
         m_gridOld.addEventListener("click",onGridOld);
         m_btnStart = m_mainView["fla_btnStart"];
         m_btnStart.addEventListener("click",onStartClick);
      }
      
      private function onGridOld(param1:MouseEvent) : void
      {
         var _loc4_:Array = GameData.g_goodsList.getAllSoulItems(true);
         var _loc2_:Array = [];
         var _loc3_:Boolean = false;
         for each(var _loc5_:PropBaseData in _loc4_)
         {
            if(_loc5_.itemId == m_currentDataItem.soulId && _loc5_.quality <= 3)
            {
               if(_loc5_.lockState == 0)
               {
                  _loc2_.push(_loc5_);
               }
               else
               {
                  _loc3_ = true;
                  PromptControl.getInstance().autoDestroyTextAtPosition("你的背包里的存在" + TranslateAttrControl.getInstance().getNeedProp().name + "有禁武魂,无法选择背包中的该武魂",500,80);
               }
            }
         }
         if(_loc2_.length <= 0 && _loc3_ == false)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("你的背包里没有" + TranslateAttrControl.getInstance().getNeedProp().name + "请检查是否正在出战中");
            return;
         }
         if(_loc2_.length > 0)
         {
            ChooseSoulPanel.getInstance().resetData(_loc2_,"");
            ChooseSoulPanel.getInstance().openChooseSoulPanel(addPropToOld);
         }
      }
      
      private function addPropToOld(param1:PropBaseData) : void
      {
         m_oldProp = param1;
         m_gridOld.addOrUpdateIcon(param1);
         ChooseSoulPanel.getInstance().hide();
      }
      
      private function addPropToNew(param1:PropBaseData) : void
      {
         m_newProp = param1;
         m_gridNew.addOrUpdateIcon(param1);
         ChooseSoulPanel.getInstance().hide();
      }
      
      private function onGridNew(param1:MouseEvent) : void
      {
         var _loc3_:Array = GameData.g_goodsList.getAllSoulItems(true);
         var _loc2_:Array = [];
         for each(var _loc4_:PropBaseData in _loc3_)
         {
            if(_loc4_.itemId == m_currentDataItem.soulId && _loc4_.quality == 4)
            {
               _loc2_.push(_loc4_);
            }
         }
         if(_loc2_.length <= 0)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("你的背包里没有 极" + TranslateAttrControl.getInstance().getNeedProp().name + "请检查是否正在出战中");
            return;
         }
         ChooseSoulPanel.getInstance().resetData(_loc2_,"");
         ChooseSoulPanel.getInstance().openChooseSoulPanel(addPropToNew);
      }
      
      private function onStartClick(param1:MouseEvent) : void
      {
         if(m_oldProp && m_newProp)
         {
            TranslateAttrControl.getInstance().requestTranslate(m_currentDataItem.id,m_oldProp.index,m_newProp.index);
         }
         else
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("请放入" + TranslateAttrControl.getInstance().getNeedProp().name + "武魂");
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TranslateAttr";
         mainViewClass = "TranslateAttr_MainView_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
         m_oldProp = null;
         m_gridNew.removeIcon();
         m_gridOld.removeIcon();
         m_newProp = null;
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         var _loc1_:int = TranslateAttrControl.getInstance().currentBall;
         var _loc2_:int = TranslateAttrControl.getInstance().currentBallId;
         m_currentDataItem = TranslateAttrConfigData.getInstance().getID(_loc2_);
         TranslateAttrControl.getInstance().currentSoulId = m_currentDataItem.soulId;
         m_mcTitle.gotoAndStop(m_currentDataItem.transferType);
         m_gridItem.addOrUpdateIconByPropId(_loc2_);
      }
   }
}

