package ui.inviteFriends
{
   import control.HintTextControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.system.System;
   import flash.text.TextField;
   import func.fashionRoom.FashionDataControl;
   import net.protocol.inviteFriends.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonInputText;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   
   public class InvitePanel extends CommonWindow
   {
      
      private var m_view:MovieClip;
      
      private var m_help:F_itemTip;
      
      private var m_recievBtns:Array;
      
      private var m_goods:Array;
      
      private var m_consitions:Array;
      
      private var m_editorBtn:F_button;
      
      private var m_recoveryBtn:F_button;
      
      private var m_copyBtn:F_button;
      
      private var m_editorTxt:EditorText;
      
      private var m_urlTxt:TextField;
      
      private var m_btnCopy:F_button;
      
      private var m_btnBind:F_button;
      
      private var m_codeTxt:TextField;
      
      private var m_txtInputName:CommonInputText;
      
      private var chars:Array = ["0","1","2","3","4","5","6","7","8","9","A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z"];
      
      public function InvitePanel(param1:MovieClip)
      {
         super();
         m_view = param1;
         initUI();
      }
      
      public function isHidePanel(param1:Boolean) : void
      {
         m_view.visible = param1;
      }
      
      private function initUI() : void
      {
         var _loc2_:PropBaseData = null;
         var _loc7_:PropBaseData = null;
         m_recievBtns = [];
         var _loc6_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < 4)
         {
            m_recievBtns.push(new F_button(m_view["fla_mcReward" + _loc6_.toString()]["fla_btnLinQu"]));
            m_recievBtns[_loc6_].name = "fla_btnReciev" + _loc6_.toString();
            m_recievBtns[_loc6_].enabled = false;
            _loc6_++;
         }
         m_goods = [];
         m_consitions = [];
         _loc6_ = 0;
         while(_loc6_ < 4)
         {
            m_goods.push(new F_absGrid(_loc6_,m_view["fla_mcReward" + _loc6_.toString()]["fla_mcGood0"]));
            m_goods.push(new F_absGrid(_loc6_ + 4,m_view["fla_mcReward" + _loc6_.toString()]["fla_mcGood1"]));
            m_consitions.push(m_view["fla_mcReward" + _loc6_.toString()]["fla_txtYaoQingShu"]);
            canOrNot(m_consitions[_loc6_],false);
            _loc6_++;
         }
         var _loc1_:Array = InviteFriendsControl.getInstance().initReward();
         _loc6_ = 0;
         while(_loc6_ < 4)
         {
            _loc2_ = GameData.g_propList.getProp(_loc1_[_loc6_][1][0]);
            _loc2_.curHeapNum = _loc1_[_loc6_][1][1];
            _loc7_ = GameData.g_propList.getProp(_loc1_[_loc6_][2][0]);
            _loc7_.curHeapNum = _loc1_[_loc6_][2][1];
            m_goods[_loc6_ * 2].addOrUpdateIcon(_loc2_);
            m_goods[_loc6_ * 2 + 1].addOrUpdateIcon(_loc7_);
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < m_consitions.length)
         {
            m_consitions[_loc6_].text = _loc1_[_loc6_][0];
            _loc6_++;
         }
         m_copyBtn = new F_button(m_view["fla_btnCopy"]);
         m_btnCopy = new F_button(m_view["fla_btnCopyNew"]);
         m_btnBind = new F_button(m_view["fla_btnBindNew"]);
         m_help = new F_itemTip(m_view["fla_btnHelp"]);
         m_help.tipWidth = 320;
         m_help.tipContent = "邀请规则\n1、邀请人分享<font color=\'#00FF00\'>邀请口令</font>,符合条件的被邀请人通过链接进入游戏后，双方相互绑定，并自动成为好友（除非一方好友已满）\n2、<font color=\'#FFFF00\'>被邀请人需满足:</font>最近<font color=\'#FF0000\'>60</font>天没登录过,未绑定过任何邀请人，且每位被邀请人仅能绑定一位邀请人\n3、<font color=\'#FFFF00\'>邀请人需满足:</font>邀请人数不超过<font color=\'#FF0000\'>50</font>人,城池已收复\n4、成功绑定后,被邀请人可看到回归任务,完成任务可领取奖励；邀请人可查看最先绑定的4名被邀请人的任务进度，并依据对方进度领取奖励\n5、<font color=\'#FFFF00\'>解除绑定:</font>被邀请人连续<font color=\'#FF0000\'>7</font>天不登录,邀请人可解除绑定,每个邀请人最多可解除绑定<font color=\'#FF0000\'>3</font>次。解除绑定后，对应被邀请人的回归任务也会清除，需要重新邀请其他玩家才可继续领取回归玩家的回归任务进度奖励。被邀请人解除绑定后，无法再绑定其他玩家\n6、成功绑定后，所有被邀请人累计充值元宝达到指定目标，邀请人即可领取对应档位奖励";
         m_recoveryBtn = new F_button(m_view["fla_btnRecovery"]);
         m_recoveryBtn.visible = false;
         m_editorTxt = new EditorText(m_view["fla_txtSlogan"]);
         m_editorTxt.editorOrNot(false);
         m_editorTxt.htmlText = "<font color=\'#000000\'>神将世界十四周年庆隆重开启，点击登录领取高级星魂石、永久纪念背景卡、绝版强力武魂等豪礼!</font>";
         m_editorTxt.visible = false;
         m_urlTxt = m_view["fla_txtURL"];
         canOrNot(m_urlTxt,false);
         m_urlTxt.htmlText = "<font color=\'#0000FF\' size=\'14px\'>http://sjsj.4399.com/#uid=" + Encrypt.encryptNumber(GameData.me.id) + "</font>";
         m_urlTxt.visible = false;
         m_txtInputName = new CommonInputText(m_view["fla_txtInput"],this,0);
         m_txtInputName.maxChar = 20;
         m_txtInputName.focusInColor = "#0000FF";
         m_txtInputName.focusOutColor = "#0000FF";
         m_txtInputName.bold = true;
         m_codeTxt = m_view["fla_txtCodeMy"];
         canOrNot(m_codeTxt,false);
         var _loc3_:int = Encrypt.encryptNumber(GameData.me.id);
         var _loc4_:int = _loc3_ % 10;
         var _loc5_:String = chars[_loc4_] + chars[_loc4_ + 5];
         m_codeTxt.text = _loc5_ + "a" + _loc3_.toString(16);
         initListener();
         updateReward();
      }
      
      private function initListener() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_recievBtns.length)
         {
            m_recievBtns[_loc1_].addEventListener("click",onClickRecie);
            _loc1_++;
         }
         m_copyBtn.addEventListener("click",onCopy);
         m_btnCopy.addEventListener("click",onCopyNew);
         m_btnBind.addEventListener("click",onBind);
      }
      
      private function randomString(param1:int) : String
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:String = "";
         _loc3_ = 0;
         while(_loc3_ < param1)
         {
            _loc4_ = Math.ceil(Math.random() * 35);
            _loc2_ += chars[_loc4_];
            _loc3_++;
         }
         return _loc2_;
      }
      
      private function canOrNot(param1:TextField, param2:Boolean) : void
      {
         param1.selectable = param2;
         param1.mouseEnabled = param2;
      }
      
      private function onRecovery(param1:MouseEvent) : void
      {
         m_editorTxt.htmlText = "<font color=\'#000000\'>  呼朋唤友,共贺新春！</font>";
         m_editorTxt.editorOrNot(false);
      }
      
      private function onEditor(param1:MouseEvent) : void
      {
         m_editorTxt.sem_textocus(true);
         m_editorTxt.editorOrNot(true);
         m_editorTxt.htmlText = "<font color=\'#0000FF\'>  呼朋唤友,共贺新春！</font>";
      }
      
      private function onCopy(param1:MouseEvent) : void
      {
         System.setClipboard(m_editorTxt.text + m_urlTxt.text);
         PromptControl.getInstance().autoDestroyText("复制邀请码成功，右键粘贴分享给好友！");
      }
      
      private function onCopyNew(param1:MouseEvent) : void
      {
         System.setClipboard(m_codeTxt.text);
         PromptControl.getInstance().autoDestroyText("复制邀请码成功，右键粘贴分享给好友！");
      }
      
      private function onBind(param1:MouseEvent) : void
      {
         var quantity:String;
         var server:String;
         var _sendID:int;
         var id:int;
         var _msg:String;
         var _prompt:PromptMsgCanCallBack;
         var event:MouseEvent = param1;
         var confirmClick:* = function():void
         {
            Send.sendPlayerData(id);
         };
         trace("我输入的邀请码为:",m_txtInputName.getContentStr());
         quantity = m_txtInputName.getContentStr().substring(3);
         server = m_txtInputName.getContentStr().substring(2,3);
         _sendID = parseInt(quantity,16);
         id = Encrypt.decryptNumber(_sendID);
         if(server != "a" && server != "A")
         {
            PromptControl.getInstance().autoDestroyText("非极致服邀请码！");
            return;
         }
         if(id != -1)
         {
            _msg = "本次活动仅可绑定<font color=\'#FF0000\'>一名</font>玩家，是否确认绑定？";
            _prompt = new PromptMsgCanCallBack(_msg,"提示",2,confirmClick);
            _prompt.yesLabel = "确定";
            _prompt.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_prompt);
         }
         trace("我实际上传给后端的:",_sendID,id);
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         (m_txtInputName as CommonInputText).setText("");
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      private function onClickRecie(param1:MouseEvent) : void
      {
         if(FashionDataControl.getInstance().getEmptyStationCount() < 1)
         {
            HintTextControl.getInstance().showMsgById(805);
         }
         else
         {
            switch(param1.target.name)
            {
               case "fla_btnReciev0":
                  Send.sendGetReward(1);
                  break;
               case "fla_btnReciev1":
                  Send.sendGetReward(2);
                  break;
               case "fla_btnReciev2":
                  Send.sendGetReward(3);
                  break;
               case "fla_btnReciev3":
                  Send.sendGetReward(4);
            }
         }
      }
      
      public function updateReward() : void
      {
         var _loc1_:int = 0;
         if(!m_view)
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            canReciveReward(_loc1_,InviteFriendsData.rewardArr[_loc1_]);
            _loc1_++;
         }
      }
      
      private function canReciveReward(param1:int, param2:int) : void
      {
         if(param2 == 1)
         {
            m_recievBtns[param1].visible = true;
            m_recievBtns[param1].enabled = true;
         }
         else if(param2 == 0)
         {
            m_recievBtns[param1].visible = true;
            m_recievBtns[param1].enabled = false;
         }
         else if(param2 == 2)
         {
            m_recievBtns[param1].visible = false;
         }
      }
   }
}

