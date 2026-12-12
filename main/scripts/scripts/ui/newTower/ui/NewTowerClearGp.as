package ui.newTower.ui
{
   import control.gp.GPControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import ui.newTower.NewTowerControl;
   import ui.newTower.data.NewTowerConfigData;
   import ui.newTower.data.NewTowerData;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   import utils.StringUtil;
   
   public class NewTowerClearGp extends CommonWindow
   {
      
      private var m_selectLayerVec:Vector.<NewTowerSelectLayer>;
      
      private var m_btnClear:SimpleButton;
      
      private var m_btnGP:SimpleButton;
      
      private var m_txtKeyNum:F_label;
      
      public function NewTowerClearGp(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_selectLayerVec = new Vector.<NewTowerSelectLayer>();
         _loc1_ = 1;
         while(_loc1_ <= 7)
         {
            m_selectLayerVec.push(new NewTowerSelectLayer(m_mainView["fla_mcSelect" + _loc1_],this,_loc1_));
            m_selectLayerVec[_loc1_ - 1].addEventListener("click",onCheckBoxClick);
            _loc1_++;
         }
         m_btnGP = m_mainView["fla_btnGp"];
         m_btnClear = m_mainView["fla_btnClear"];
         m_txtKeyNum = new F_label(m_mainView["fla_txtKeyNum"]);
         m_txtKeyNum.bold = true;
         m_btnClear.addEventListener("click",onClearClick);
         m_btnGP.addEventListener("click",onGPClick);
      }
      
      private function onGPClick(param1:MouseEvent) : void
      {
         GPControl.getInstance().openQuickPayPanel();
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < m_selectLayerVec.length)
         {
            if(m_selectLayerVec[_loc4_].checkIsSelect())
            {
               _loc2_++;
            }
            _loc4_++;
         }
         var _loc3_:int = NewTowerControl.getInstance().funcData.keyNum;
         if(_loc2_ <= _loc3_)
         {
            m_txtKeyNum.htmlText = StringUtil.format("<font color=\'#00ff00\'>{0}/{1}</font>",_loc2_,_loc3_);
         }
         else
         {
            m_txtKeyNum.htmlText = StringUtil.format("<font color=\'#ff0000\'>{0}/{1}</font>",_loc2_,_loc3_);
         }
      }
      
      private function onClearClick(param1:MouseEvent) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Vector.<PropBaseData> = undefined;
         var _loc3_:int = 0;
         var _loc9_:PropBaseData = null;
         var _loc2_:NewTowerData = NewTowerControl.getInstance().funcData;
         var _loc4_:Array = [];
         var _loc10_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < m_selectLayerVec.length)
         {
            if(m_selectLayerVec[_loc6_].checkIsSelect())
            {
               _loc7_ = (_loc6_ + 1) * 10;
               _loc8_ = NewTowerConfigData.getInstance().getLayerDataItem(_loc7_).bigRewardVec;
               _loc3_ = _loc2_.isGetSoul == 0 ? 1 : 0;
               _loc9_ = GameData.g_propList.getProp(_loc8_[_loc3_].itemId);
               _loc9_.curHeapNum = _loc8_[_loc3_].curHeapNum;
               _loc10_.push(_loc9_);
               _loc4_.push(_loc6_ + 1);
            }
            _loc6_++;
         }
         if(_loc4_.length == 0)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("请选择要扫荡哪一重楼");
            return;
         }
         var _loc5_:int = NewTowerControl.getInstance().funcData.keyNum;
         if(_loc5_ < _loc4_.length)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("你的钥匙不足");
            return;
         }
         if(CommonUtils.checkBagEnoughWithData(_loc10_))
         {
            this.hide();
            NewTowerControl.getInstance().openTowerProgressPanel(_loc4_);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "NewTower";
         mainViewClass = "NewTower_ClearGp_Mc";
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
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         super.updateWhenShow();
         var _loc1_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < m_selectLayerVec.length)
         {
            if(m_selectLayerVec[_loc3_].checkIsSelect())
            {
               _loc1_++;
            }
            _loc3_++;
         }
         var _loc2_:int = NewTowerControl.getInstance().funcData.keyNum;
         if(_loc1_ <= _loc2_)
         {
            m_txtKeyNum.htmlText = StringUtil.format("<font color=\'#00ff00\'>{0}/{1}</font>",_loc1_,_loc2_);
         }
         else
         {
            m_txtKeyNum.htmlText = StringUtil.format("<font color=\'#ff0000\'>{0}/{1}</font>",_loc1_,_loc2_);
         }
         if(GameData.me.vipStatus == 1 || GameData.me.vipStatus == 3)
         {
            m_btnClear.visible = true;
            m_btnGP.visible = false;
         }
         else
         {
            m_btnClear.visible = false;
            m_btnGP.visible = true;
         }
         _loc4_ = 0;
         while(_loc4_ < m_selectLayerVec.length)
         {
            if(NewTowerControl.getInstance().funcData.historyMax >= (_loc4_ + 1) * 10)
            {
               m_selectLayerVec[_loc4_].setEnable(true);
            }
            else
            {
               m_selectLayerVec[_loc4_].setEnable(false);
            }
            _loc4_++;
         }
      }
   }
}

