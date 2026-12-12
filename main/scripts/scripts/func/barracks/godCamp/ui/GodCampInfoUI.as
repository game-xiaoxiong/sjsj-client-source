package func.barracks.godCamp.ui
{
   import cfg.Global;
   import control.MoneyControl;
   import control.TimeManage;
   import event.LocalEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import func.barracks.data.GodCampConfigData;
   import func.barracks.data.GodCampIconConfigData;
   import func.barracks.data.GodCampIconConfigDataItem;
   import func.barracks.godCamp.GodCampBuildingData;
   import func.barracks.godCamp.GodCampControl;
   import func.barracks.protocal.GodCampSend;
   import func.kingdom.data.KingdomDataControl;
   import render.role.PlayerFashion;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class GodCampInfoUI extends CommonSubUI
   {
      
      private var m_playerFashionContainer:MovieClip;
      
      private var m_btnSetIcon:GodCampFuncBtn;
      
      private var m_playerFashion:PlayerFashion;
      
      private var m_txtCampName:F_label;
      
      private var m_txtLevel:F_label;
      
      private var m_txtExploit:F_label;
      
      private var m_txtFood:F_label;
      
      private var m_txtStone:F_label;
      
      private var m_txtGodStone:F_label;
      
      private var m_txtMemberNum:F_label;
      
      private var m_btnDismiss:GodCampFuncBtn;
      
      private var m_btnQuit:GodCampFuncBtn;
      
      private var m_btnChangeName:GodCampFuncBtn;
      
      private var m_btnLevelUp:GodCampFuncBtn;
      
      private var m_btnDonate:GodCampFuncBtn;
      
      private var m_btnVerify:GodCampFuncBtn;
      
      private var m_btnRecover:GodCampFuncBtn;
      
      private var m_foodTip:F_itemTip;
      
      private var m_stoneTip:F_itemTip;
      
      private var m_godStoneTip:F_itemTip;
      
      private var m_recoverTip:F_itemTip;
      
      private var m_godcampShowUI:GodCampIconHolder;
      
      public function GodCampInfoUI(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_playerFashionContainer = m_content["fla_mcPlayerHead"];
         m_godcampShowUI = new GodCampIconHolder(m_content["fla_mcIcon"],m_parentPanel,0);
         m_playerFashion = new PlayerFashion();
         m_playerFashion.setNationIconVisible(false);
         m_txtCampName = new F_label(m_content["fla_txtCampName"]);
         m_txtLevel = new F_label(m_content["fla_txtLevel"]);
         m_txtExploit = new F_label(m_content["fla_txtExploit"]);
         m_txtMemberNum = new F_label(m_content["fla_txtNum"]);
         m_txtFood = new F_label(m_content["fla_txtFood"]);
         m_txtStone = new F_label(m_content["fla_txtStone"]);
         m_txtGodStone = new F_label(m_content["fla_txtGodStone"]);
         m_btnRecover = new GodCampFuncBtn(m_content["fla_btnRecover"],16,m_parentPanel);
         m_btnSetIcon = new GodCampFuncBtn(m_content["fla_btnSetIcon"],123,m_parentPanel);
         m_recoverTip = new F_itemTip(m_content["fla_btnRecover"]);
         m_txtCampName.bold = true;
         m_txtFood.bold = true;
         m_txtGodStone.bold = true;
         m_txtLevel.bold = true;
         m_txtMemberNum.bold = true;
         m_txtStone.bold = true;
         m_foodTip = new F_itemTip(m_txtFood.textField);
         m_stoneTip = new F_itemTip(m_txtStone.textField);
         m_godStoneTip = new F_itemTip(m_txtGodStone.textField);
         m_btnVerify = new GodCampFuncBtn(m_content["fla_btnVerify"],111);
         m_btnChangeName = new GodCampFuncBtn(m_content["fla_btnChangeName"],100);
         m_btnDonate = new GodCampFuncBtn(m_content["fla_btnDonate"],103);
         m_btnLevelUp = new GodCampFuncBtn(m_content["fla_btnLevelUp"],101);
         m_btnDismiss = new GodCampFuncBtn(m_content["fla_btnDismiss"],15);
         m_btnQuit = new GodCampFuncBtn(m_content["fla_btnQuit"],14);
         m_btnLevelUp.updateParamArr(0);
         TimeManage.getInstance().add(1000,updateTipContent);
         Global.g_LocalEvents.addEventListener("updateGameMoney",onUpdateMoney);
      }
      
      private function onUpdateMoney(param1:LocalEvent) : void
      {
         this.m_txtExploit.text = "军功：" + MoneyControl.getInstance().exploit.toString();
      }
      
      private function updateTipContent() : void
      {
         var _loc2_:int = GodCampControl.getInstance().godCampFuncData.dismissTime - DateManage.getInstance().getTime().getTime() / 1000;
         var _loc1_:String = CommonUtils.getChangeTimeFormat(_loc2_,2);
         if(GodCampControl.getInstance().godCampFuncData.dismissTime > 0 && _loc2_ <= 0)
         {
            GodCampControl.getInstance().getGodCampPanel().hide();
            GodCampSend.request_dismiss_barracks();
            TimeManage.getInstance().remove(updateTipContent);
         }
         m_recoverTip.tipContent = "距离军营正式解散还有" + _loc1_;
      }
      
      override public function abs_update() : void
      {
         var _loc6_:int = 0;
         var _loc13_:GodCampIconConfigDataItem = null;
         var _loc5_:int = 0;
         var _loc3_:String = null;
         super.abs_update();
         m_btnSetIcon.abs_update();
         var _loc10_:GodCampBuildingData = GodCampControl.getInstance().godCampFuncData;
         m_txtCampName.text = _loc10_.godCampName;
         m_txtFood.text = _loc10_.getRes(34).toString();
         m_txtGodStone.text = _loc10_.getRes(36).toString();
         m_txtStone.text = _loc10_.getRes(33).toString();
         m_txtLevel.text = "Lv." + _loc10_.level;
         var _loc1_:int = GodCampConfigData.getInstance().getPosCountByLevel(_loc10_.level).total;
         m_txtMemberNum.text = _loc10_.memberPlayerVec.length.toString() + "/" + _loc1_;
         var _loc8_:Array = GodCampControl.getInstance().myGodCampIconData.currentIndexArr;
         _loc6_ = 1;
         while(_loc6_ <= 4)
         {
            _loc13_ = GodCampIconConfigData.getInstance().getItem(_loc8_[_loc6_]);
            m_godcampShowUI.setIcon(_loc6_,_loc13_);
            _loc6_++;
         }
         m_btnChangeName.abs_update();
         m_btnDismiss.abs_update();
         m_btnQuit.abs_update();
         m_btnRecover.abs_update();
         m_btnDonate.abs_update();
         m_btnLevelUp.abs_update();
         m_btnVerify.abs_update();
         this.onUpdateMoney(null);
         if(_loc10_.generalMemberData)
         {
            m_playerFashion.reset(_loc10_.generalMemberData.playerData);
         }
         var _loc4_:int = int(_loc10_.level + 1 >= 25 ? 25 : _loc10_.level);
         var _loc12_:Array = KingdomDataControl.getInstance().getLevelUpCostByBuildingAndLevel(8,_loc4_);
         var _loc11_:Array = [m_stoneTip,m_foodTip,m_godStoneTip];
         var _loc2_:Array = ["石头","肉块","神军石"];
         var _loc7_:Array = [_loc12_[33],_loc12_[34],_loc12_[36]];
         var _loc9_:Array = [_loc10_.getRes(33),_loc10_.getRes(34),_loc10_.getRes(36)];
         _loc5_ = 0;
         while(_loc5_ < _loc11_.length)
         {
            if(_loc10_.level >= 25)
            {
               _loc11_[_loc5_].tipContent = "";
            }
            else
            {
               _loc3_ = _loc9_[_loc5_] < _loc7_[_loc5_] ? "ff0000" : "00ff00";
               _loc11_[_loc5_].tipContent = StringUtil.format("升级需要{0}:\n<font color=\'#{2}\'>{1}</font>",_loc2_[_loc5_],_loc7_[_loc5_],_loc3_);
            }
            _loc5_++;
         }
      }
   }
}

