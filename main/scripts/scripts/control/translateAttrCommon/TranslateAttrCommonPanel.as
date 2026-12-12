package control.translateAttrCommon
{
   import control.prompt.PromptWindowControl;
   import control.translateAttr.TranslateAttrConfigDataItem;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.handBook.chooseSoul.ChooseSoulPanel;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   
   public class TranslateAttrCommonPanel extends CommonWindow
   {
      
      private static var TRANSLATEATTR_NAME:Array = ["","等级","魂解","星魂","心法","天命"];
      
      private var m_mcTitle:MovieClip;
      
      private var m_gridOld:F_absGrid;
      
      private var m_gridNew:F_absGrid;
      
      private var m_gridItem:F_absGrid;
      
      private var m_btnStart:SimpleButton;
      
      private var m_oldProp:PropBaseData;
      
      private var m_newProp:PropBaseData;
      
      private var m_ballItem:PropBaseData;
      
      private var m_currentDataItem:TranslateAttrConfigDataItem;
      
      private var m_currentAllSoul:Array;
      
      public function TranslateAttrCommonPanel(param1:MovieClip = null)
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
      
      private function addPropToOld(param1:PropBaseData) : void
      {
         m_oldProp = param1;
         m_gridOld.addOrUpdateIcon(param1);
         ChooseSoulPanel.getInstance().hide();
      }
      
      private function onGridOld(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Array = GameData.g_goodsList.getAllSoulItems(true);
         var _loc2_:Array = [];
         for each(var _loc5_:PropBaseData in _loc4_)
         {
            _loc3_ = 0;
            while(_loc3_ < m_currentAllSoul.length)
            {
               if(_loc5_.itemId == m_currentAllSoul[_loc3_] && _loc5_.quality <= 3)
               {
                  if(_loc5_.lockState == 0 && _loc5_.lockState2 == 0 && _loc5_.lockState3 == 0)
                  {
                     if(!m_newProp || m_newProp.itemId == _loc5_.itemId)
                     {
                        _loc2_.push(_loc5_);
                     }
                  }
               }
               _loc3_++;
            }
         }
         if(_loc2_.length <= 0)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("背包里没有符合可以转移的武魂");
            return;
         }
         if(_loc2_.length > 0)
         {
            ChooseSoulPanel.getInstance().resetData(_loc2_,"");
            ChooseSoulPanel.getInstance().openChooseSoulPanel(addPropToOld);
         }
      }
      
      private function addPropToNew(param1:PropBaseData) : void
      {
         m_newProp = param1;
         m_gridNew.addOrUpdateIcon(param1);
         ChooseSoulPanel.getInstance().hide();
      }
      
      private function checkCanTranslate(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_currentAllSoul.length)
         {
            if(m_currentAllSoul[_loc2_] == param1)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      private function onGridNew(param1:MouseEvent) : void
      {
         var _loc3_:Array = GameData.g_goodsList.getAllSoulItems(true);
         var _loc2_:Array = [];
         for each(var _loc4_:PropBaseData in _loc3_)
         {
            if(_loc4_.quality == 4 && _loc4_.lockState == 0 && _loc4_.lockState2 == 0 && _loc4_.lockState3 == 0 && checkCanTranslate(_loc4_.itemId))
            {
               if(!m_oldProp || m_oldProp.itemId == _loc4_.itemId)
               {
                  _loc2_.push(_loc4_);
               }
            }
         }
         if(_loc2_.length <= 0)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("背包里没有符合转移的目标极武魂");
            return;
         }
         ChooseSoulPanel.getInstance().resetData(_loc2_,"");
         ChooseSoulPanel.getInstance().openChooseSoulPanel(addPropToNew);
      }
      
      private function onStartClick(param1:MouseEvent) : void
      {
         if(!m_oldProp || !m_newProp)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("请放入对应的武魂");
            return;
         }
         var _loc3_:String = "确定使用[<font color=\'#ff0000\'>" + m_ballItem.name + "</font>]进行武魂<font color=\'#ff0000\'>" + TRANSLATEATTR_NAME[TranslateAttrComonControl.getInstance().currentBall] + "</font>转移?";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"系统提示",4,doTranslate);
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function doTranslate() : void
      {
         TranslateAttrComonControl.getInstance().requestTranslate(m_currentDataItem.id,m_oldProp.index,m_newProp.index);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TranslateAttrCommon";
         mainViewClass = "TranslateAttrCommon_MainView_Mc";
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
         var _loc1_:int = TranslateAttrComonControl.getInstance().currentBall;
         var _loc2_:int = TranslateAttrComonControl.getInstance().currentBallId;
         m_currentDataItem = TranslateAttrComConfigData.getInstance().getID(_loc2_);
         m_currentAllSoul = TranslateAttrComConfigData.getInstance().getAllSoulArr(_loc2_);
         TranslateAttrComonControl.getInstance().currentSoulId = m_currentDataItem.soulId;
         m_mcTitle.gotoAndStop(m_currentDataItem.transferType);
         m_ballItem = GameData.g_propList.getProp(_loc2_);
         m_gridItem.addOrUpdateIcon(m_ballItem);
      }
   }
}

