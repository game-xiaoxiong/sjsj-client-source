package ui.soul.deityWeapon
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.DeityWeaponXmlData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import newFunc.deityWeapon.DeityWeaponControl;
   import newFunc.deityWeapon.DeityWeaponData;
   import newFunc.deityWeapon.DeityWeaponSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class DeityWeaponGrid extends UIComponent
   {
      
      private var m_content:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_mcWear:MovieClip;
      
      private var m_btnWear:SimpleButton;
      
      private var m_btnDecompose:SimpleButton;
      
      private var m_weaponGrid:F_absGrid;
      
      private var m_mcHolePoint:MovieClip;
      
      private var m_holePointVec:Vector.<MovieClip>;
      
      private var m_data:DeityWeaponData;
      
      public function DeityWeaponGrid(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:MovieClip = null;
         var _loc2_:int = 0;
         m_txtName = new F_label(m_content["fla_txtName"]);
         m_mcWear = m_content["fla_mcWear"];
         m_btnWear = m_content["fla_btnWear"] as SimpleButton;
         m_btnDecompose = m_content["fla_btnDecompose"] as SimpleButton;
         m_weaponGrid = new F_absGrid(1,m_content["fla_mcWeaponItem"]);
         m_mcHolePoint = m_content["fla_mcHolePoint"];
         m_holePointVec = new Vector.<MovieClip>();
         _loc2_ = 1;
         while(_loc2_ < 4)
         {
            _loc1_ = m_mcHolePoint["fla_mcHolePoint" + _loc2_];
            _loc1_.gotoAndStop(1);
            m_holePointVec.push(_loc1_);
            _loc2_++;
         }
         m_btnWear.addEventListener("click",onWearClick);
         m_btnDecompose.addEventListener("click",onDecomposeClick);
      }
      
      private function onWearClick(param1:MouseEvent) : void
      {
         var _loc2_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         if(this.m_data && this.m_data.specId != _loc2_.ball.deityWeaponId)
         {
            DeityWeaponSend.sendEqupWeapon(this.m_data.specId,_loc2_.slotId);
         }
      }
      
      private function onDecomposeClick(param1:MouseEvent) : void
      {
         var _loc5_:Array = null;
         var _loc8_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:PropBaseData = null;
         var _loc7_:int = 0;
         var _loc6_:String = null;
         var _loc9_:PromptMsgCanCallBack = null;
         if(!this.m_data)
         {
            PromptControl.getInstance().autoDestroyText("神兵不存在");
            return;
         }
         var _loc3_:String = "";
         var _loc10_:DeityWeaponXmlData = SoulModel.getInstance().getDeityWeapon().getValue(this.m_data.itemId);
         if(_loc10_)
         {
            switch(this.m_data.quality - 1)
            {
               case 0:
                  _loc5_ = _loc10_.returnMaterial1;
                  break;
               case 1:
                  _loc5_ = _loc10_.returnMaterial2;
                  break;
               case 2:
                  _loc5_ = _loc10_.returnMaterial3;
            }
         }
         if(_loc5_)
         {
            _loc8_ = int(_loc5_.length);
            _loc7_ = 0;
            while(_loc7_ < _loc8_)
            {
               _loc2_ = _loc5_[_loc7_];
               _loc4_ = GameData.g_propList.getProp(int(_loc2_[0]));
               if(_loc4_)
               {
                  _loc3_ = _loc3_ + _loc4_.name + "x" + _loc2_[1];
               }
               if(_loc7_ != _loc8_ - 1)
               {
                  _loc3_ += ",";
               }
               _loc7_++;
            }
         }
         if(m_data.quality >= 3 || !DeityWeaponControl.getInstance().decomposeAlert)
         {
            _loc6_ = "分解后将返还材料：" + _loc3_ + ",神兵被永久删除，确认分解？";
            _loc9_ = new PromptMsgCanCallBack(_loc6_,"提示",4);
            _loc9_.yesLabel = "确定";
            if(m_data.quality < 3)
            {
               _loc9_.checkLabel = "本次登录不再提示";
               _loc9_.checkBoxCallBack = onCheckBoxCallBack;
            }
            _loc9_.yesCallBack = sendDecompose;
            _loc9_.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_loc9_);
         }
         else
         {
            this.sendDecompose();
         }
      }
      
      private function sendDecompose() : void
      {
         DeityWeaponSend.sendDecompose(this.m_data.specId);
      }
      
      private function onCheckBoxCallBack(param1:Boolean) : void
      {
         DeityWeaponControl.getInstance().decomposeAlert = param1;
      }
      
      public function setData(param1:DeityWeaponData) : void
      {
         var _loc2_:PropBaseData = null;
         var _loc3_:int = 0;
         m_data = param1;
         if(param1)
         {
            this.m_mcWear.visible = param1.isWear == 1;
            this.m_btnWear.visible = param1.isWear == 0;
            this.m_btnDecompose.visible = param1.isWear == 0 && param1.quality < 4 && param1.isDefault == 0;
            _loc2_ = GameData.g_propList.getProp(param1.itemId);
            if(_loc2_)
            {
               _loc2_.quality = param1.quality;
               m_txtName.text = _loc2_.name;
            }
            m_weaponGrid.addOrUpdateIcon(_loc2_);
            this.m_content.visible = true;
            _loc3_ = 0;
            while(_loc3_ < this.m_holePointVec.length)
            {
               (this.m_holePointVec[_loc3_] as MovieClip).visible = param1.quality >= 3;
               if(param1.holeOpenCount > _loc3_)
               {
                  (this.m_holePointVec[_loc3_] as MovieClip).gotoAndStop(2);
               }
               else
               {
                  (this.m_holePointVec[_loc3_] as MovieClip).gotoAndStop(1);
               }
               _loc3_++;
            }
         }
         else
         {
            this.m_content.visible = false;
         }
      }
   }
}

