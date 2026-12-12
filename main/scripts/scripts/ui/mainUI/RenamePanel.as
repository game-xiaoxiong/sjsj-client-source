package ui.mainUI
{
   import control.data.DataBackpackControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.ByteArray;
   import net.BufferFactory;
   import net.SendData;
   import risk.sociaty.RickSociatyNameRequest;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonInputText;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   import utils.StringUtil;
   
   public class RenamePanel extends CommonWindow
   {
      
      private var m_CardID:int = 18298;
      
      private var m_SuperCardID:int = 18302;
      
      private var m_btnClose:SimpleButton;
      
      private var m_btnSave:SimpleButton;
      
      private var m_txtInputName:CommonInputText;
      
      private var m_txtName:F_label;
      
      private var m_txtOldName:F_label;
      
      private var m_txtNameDesc:F_label;
      
      private var m_txtTips:F_label;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_ownSuper:int;
      
      private var m_txtOldNameDes:F_label;
      
      private var m_mcDes:MovieClip;
      
      private var m_btnDes:SimpleButton;
      
      private var m_nameList:Array;
      
      private var m_show:Boolean = false;
      
      public function RenamePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc4_:TextField = null;
         var _loc1_:TextField = null;
         super.abs_initChildrenName();
         m_btnClose = m_mainView["fla_btnClose"];
         m_btnSave = m_mainView["fla_btnSave"];
         m_btnBuy = m_mainView["fla_btnBuy"];
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         m_btnSave.addEventListener("click",onBtnSaveClicked);
         m_btnBuy.addEventListener("click",onBtnBuyClicked);
         m_txtInputName = new CommonInputText(m_mainView["fla_txtInputName"],this,0);
         m_txtInputName.restrict = "a-zA-Z0-9一-龥";
         m_txtInputName.maxChar = 6;
         m_txtName = new F_label(m_mainView["fla_txtName"]);
         m_txtOldName = new F_label(m_mainView["fla_txtOldName"]);
         m_txtOldName.visible = false;
         m_txtOldNameDes = new F_label(m_mainView["m_txtOldNameDes"]);
         m_txtOldNameDes.visible = false;
         m_txtTips = new F_label(m_mainView["fla_txtTips"]);
         m_txtNameDesc = new F_label(m_mainView["fla_txtNameDesc"]);
         m_btnDes = m_mainView["fla_btnDes"];
         m_btnDes.addEventListener("click",onShow);
         m_mcDes = m_mainView["fla_mcDes"];
         m_btnDesClose = m_mcDes["fla_btnClose"];
         m_btnDesClose.addEventListener("click",onBtnClose);
         m_mcDes.visible = m_show;
         m_nameList = [];
         _loc3_ = 0;
         while(_loc3_ < 10)
         {
            _loc2_ = m_mcDes["fla_mcItem" + _loc3_];
            _loc4_ = _loc2_["fla_txtName"];
            _loc1_ = _loc2_["fla_txtTime"];
            m_nameList.push([_loc2_,_loc4_,_loc1_]);
            _loc3_++;
         }
         addElement(m_mainView);
         m_mainView.x = 370;
         m_mainView.y = 30;
      }
      
      private function onShow(param1:MouseEvent) : void
      {
         m_mcDes.visible = !m_show;
      }
      
      private function onBtnClose(param1:MouseEvent) : void
      {
         m_show = false;
         m_mcDes.visible = m_show;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         if(initialized)
         {
            return;
         }
         m_layer = 7;
         exclusiveType = 2;
         tabEnabled = false;
         resourceName = "MainUI_PersonPanel";
         mainViewClass = "SJ_MainUI_RenamePanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         refresh();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         refresh();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         refresh();
      }
      
      override public function hide() : void
      {
         super.hide();
         onBtnCloseClicked(null);
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         (m_txtInputName as CommonInputText).setText("");
         this.visible = false;
         m_show = false;
         m_mcDes.visible = m_show;
      }
      
      private function onBtnBuyClicked(param1:MouseEvent) : void
      {
         var _loc3_:int = DataBackpackControl.getInstance().getCountBySubType(m_CardID);
         if(_loc3_ > 0)
         {
            PromptControl.getInstance().autoDestroyText("已经拥有改名卡，无需购买");
            return;
         }
         var _loc2_:MallData = MallDataControl.getInstance().getMallDataById(m_CardID);
         if(_loc2_ == null)
         {
            PromptControl.getInstance().autoDestroyText("道具不存在");
            return;
         }
         var _loc4_:PropBaseData = _loc2_.prop;
         ShopControl.getInstance().openBuyWindow(_loc4_,0,0,_loc2_,true);
      }
      
      private function onBtnSaveClicked(param1:MouseEvent) : void
      {
         var rename:Function;
         var failCallback:Function;
         var ev:MouseEvent = param1;
         if(m_txtInputName.getContentStr() == "")
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("修改的名字不能为空");
            return;
         }
         if(m_txtInputName.getContentStr() == GameData.me.name)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("修改的名字相同");
            return;
         }
         rename = function():void
         {
            if(StringUtil.getMaskWord().IsKeyWord(m_txtInputName.getContentStr()))
            {
               (m_txtInputName as CommonInputText).setText("");
               PromptControl.getInstance().autoDestroyTextAtMousePosition("修改的名字含有敏感词");
               return;
            }
            var _loc2_:String = "";
            if(GameData.me.oldNameTime)
            {
               _loc2_ = "上次改名时间:" + CommonUtils.getChangeTimeFormat(GameData.me.oldNameTime,3);
            }
            m_ownSuper = DataBackpackControl.getInstance().getCountBySubType(m_SuperCardID);
            var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack("确定将名字：<font color=\'#000000\'>" + GameData.me.name + "</font>改为<font color=\'#224b8f\'>" + m_txtInputName.getContentStr() + "</font>?\n(每隔14天才可以改一次名字哦~)","提示",3);
            _loc1_.yesLabel = "确定";
            _loc1_.yesCallBack = doRename;
            _loc1_.tipContent = _loc2_;
            _loc1_.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_loc1_);
         };
         failCallback = function():void
         {
         };
         RickSociatyNameRequest.checkName(m_txtInputName.getContentStr(),rename,failCallback,true,true);
      }
      
      private function doRename() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(28807);
         _loc1_.writeUTF(m_txtInputName.getContentStr());
         SendData.sendGameData(_loc1_);
      }
      
      public function refresh() : void
      {
         var _loc1_:int = 0;
         this.m_txtName.text = GameData.me.name;
         if(GameData.me.oldName != "")
         {
            m_txtOldName.visible = true;
            m_txtOldNameDes.visible = true;
            m_txtOldName.text = GameData.me.oldName;
         }
         else
         {
            m_txtOldName.visible = false;
            m_txtOldNameDes.visible = false;
         }
         m_txtTips.text = "是否使用【改名卡】进行修改角色的名称？";
         m_txtInputName.visible = true;
         m_txtNameDesc.text = "修改名字：";
         m_btnBuy.visible = true;
         var _loc2_:Array = GameData.me.oldNameArr;
         _loc2_.sort(compare);
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            if(_loc2_ && _loc2_[_loc1_])
            {
               m_nameList[_loc1_][0].visible = true;
               m_nameList[_loc1_][1].text = _loc2_[_loc1_][0];
               m_nameList[_loc1_][2].text = CommonUtils.getChangeTimeFormat(_loc2_[_loc1_][1],3);
            }
            else
            {
               m_nameList[_loc1_][0].visible = false;
            }
            _loc1_++;
         }
      }
      
      private function compare(param1:Array, param2:Array) : int
      {
         return param2[1] - param1[1];
      }
   }
}

