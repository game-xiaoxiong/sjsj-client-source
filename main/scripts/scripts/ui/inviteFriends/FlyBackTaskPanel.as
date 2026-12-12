package ui.inviteFriends
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.activity.PromptMsgCanCallBack;
   import ui.options.OptionsControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import utils.StringUtil;
   
   public class FlyBackTaskPanel
   {
      
      private var m_view:MovieClip;
      
      private var m_MyTask:MyTaskPanel;
      
      private var m_OtherTask:MovieClip;
      
      private var m_vecChannelBtn:Vector.<F_button>;
      
      private var m_channel:int = 0;
      
      private var m_theme:MovieClip;
      
      private var m_flybackState:MovieClip;
      
      private var m_friendsNumTxt:TextField;
      
      private var m_otherName:Vector.<TextField>;
      
      private var m_arr:Array;
      
      private var m_tageList:Array;
      
      private var m_gridList:Array;
      
      private var m_mcHadList:Vector.<MovieClip>;
      
      private var rewardIdList:Array = [[12037,5],[12077,2],[22399,3],[12247,1],[12058,2]];
      
      private var rewardTageList:Array = [];
      
      private var magnifying:int = 98;
      
      private var m_mcProgress:MovieClip;
      
      private var m_mcPercentage:TextField;
      
      private var m_txtHad:TextField;
      
      private var m_txtPro:Vector.<TextField>;
      
      private var m_btnLetter:F_button;
      
      private var m_btnCancle:F_button;
      
      private var m_flybackList:Array;
      
      private var m_roleIdList:Array;
      
      private var m_progressList:Array;
      
      private var m_isCancleList:Array;
      
      private var m_redPointList:Array;
      
      private var m_redPoint:Vector.<MovieClip>;
      
      private var m_myRedPoint:MovieClip;
      
      public function FlyBackTaskPanel(param1:MovieClip)
      {
         super();
         m_view = param1;
         initUI();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_view.visible = param1;
      }
      
      private function initUI() : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         var _loc2_:Object = null;
         var _loc4_:Array = null;
         var _loc5_:PropBaseData = null;
         _loc3_ = 0;
         _loc3_ = 0;
         m_flybackState = m_view["fla_btnflybackState"];
         m_friendsNumTxt = m_view["fla_txtYaoQing"];
         m_friendsNumTxt.text = "（0/50）";
         canOrNot(m_friendsNumTxt,false);
         m_theme = m_view["fla_mcTheme"];
         m_MyTask = new MyTaskPanel(m_view["fla_myTask"] as MovieClip);
         m_otherName = new Vector.<TextField>();
         m_redPoint = new Vector.<MovieClip>();
         m_txtPro = new Vector.<TextField>();
         m_OtherTask = m_view["fla_otherTask"];
         m_OtherTask.visible = false;
         m_flybackList = [];
         m_roleIdList = [];
         m_progressList = [];
         m_isCancleList = [];
         m_redPointList = [];
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            m_otherName.push(m_view["fla_txtName" + _loc3_.toString()]);
            m_otherName[_loc3_].text = "暂未邀请";
            canOrNot(m_otherName[_loc3_],false);
            _loc3_++;
         }
         m_mcProgress = m_view["fla_otherTask"]["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_mcPercentage = m_view["fla_otherTask"]["fla_mcProgress"]["fla_mcPercentage"];
         canOrNot(m_mcPercentage,false);
         m_txtHad = m_view["fla_otherTask"]["fla_mcProgress"]["fla_txtHad"];
         canOrNot(m_txtHad,false);
         m_tageList = [];
         m_gridList = [];
         m_mcHadList = new Vector.<MovieClip>();
         var _loc1_:Object = InviteFriendsControl.getInstance().rewardCfgList;
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            _loc2_ = _loc1_[_loc3_ + 1];
            _loc4_ = StringUtil.extractStringToArrayInArray(_loc2_["Reward"]);
            m_tageList.push(m_view["fla_otherTask"]["fla_mcTage" + _loc3_]);
            m_tageList[_loc3_].gotoAndStop(1);
            m_gridList.push(new F_absGrid(_loc3_,m_view["fla_otherTask"]["fla_grid" + _loc3_]));
            m_mcHadList.push(m_view["fla_otherTask"]["fla_mcHad" + _loc3_]);
            m_mcHadList[_loc3_].visible = false;
            _loc5_ = GameData.g_propList.getProp(_loc4_[0][0]);
            _loc5_.curHeapNum = _loc4_[0][1];
            m_gridList[_loc3_].addOrUpdateIcon(_loc5_);
            m_gridList[_loc3_].addEventListener("click",onReward);
            m_txtPro.push(m_view["fla_otherTask"]["fla_txtPro" + _loc3_]);
            m_txtPro[_loc3_].text = _loc2_["Progress"];
            rewardTageList.push(int(_loc2_["Progress"]));
            if(_loc3_ == 4)
            {
               magnifying = int(_loc2_["Progress"]);
            }
            _loc3_++;
         }
         m_btnLetter = new F_button(m_view["fla_otherTask"]["fla_btnLetter"]);
         m_btnLetter.addEventListener("click",onLetter);
         m_btnCancle = new F_button(m_view["fla_otherTask"]["fla_btnCancle"]);
         m_btnCancle.addEventListener("click",onCancle);
         m_myRedPoint = m_view["fla_mcMyRedPoint"];
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            m_redPoint.push(m_view["fla_mcRedPoint" + _loc3_]);
            _loc3_++;
         }
         m_vecChannelBtn = new Vector.<F_button>();
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            m_vecChannelBtn.push(new F_button(m_view["fla_btnTask" + _loc3_]));
            m_vecChannelBtn[_loc3_].index = _loc3_;
            m_vecChannelBtn[_loc3_].addEventListener("click",OnBtnChannelClicked);
            _loc3_++;
         }
         switchChannel(this.m_channel);
      }
      
      private function canOrNot(param1:TextField, param2:Boolean) : void
      {
         param1.selectable = param2;
         param1.mouseEnabled = param2;
      }
      
      private function OnBtnChannelClicked(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         switchChannel(_loc2_.index);
      }
      
      public function switchChannel(param1:int) : void
      {
         for each(var _loc2_:F_button in m_vecChannelBtn)
         {
            _loc2_.selected = false;
         }
         if(this.m_channel != param1)
         {
            m_vecChannelBtn[this.m_channel].selected = false;
            this.m_channel = param1;
         }
         m_vecChannelBtn[this.m_channel].selected = true;
         trace("当前按钮:",this.m_channel);
         this.update();
      }
      
      private function onReward(param1:MouseEvent) : void
      {
         var _loc2_:int = m_gridList.indexOf(F_absGrid(param1.currentTarget));
         InviteFriendsSend.requestFlyBackReward(m_roleIdList[this.m_channel - 1],rewardTageList[_loc2_]);
      }
      
      private function onLetter(param1:MouseEvent) : void
      {
         OptionsControl.getInstance().privateChatHandler(m_otherName[this.m_channel - 1].text,m_roleIdList[this.m_channel - 1]);
      }
      
      private function onCancle(param1:MouseEvent) : void
      {
         var _loc3_:String = "<font color=\'#FF0000\'>确定解除与【" + m_otherName[this.m_channel - 1].text + "】的绑定？</font>\n(解绑后需重新邀请其他玩家才能获得回归奖励，最多可解绑3次)";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"系统提示",4,onSure);
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function onSure() : void
      {
         InviteFriendsSend.requestCancle(m_roleIdList[this.m_channel - 1]);
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         if(!m_view)
         {
            return;
         }
         m_roleIdList = [];
         m_progressList = [];
         m_friendsNumTxt.text = "(" + InviteFriendsControl.getInstance().flybackNum.toString() + "/50)";
         m_flybackList = InviteFriendsControl.getInstance().flybackRewardList;
         _loc1_ = 0;
         while(_loc1_ < m_flybackList.length)
         {
            m_roleIdList[_loc1_] = m_flybackList[_loc1_][0];
            m_otherName[_loc1_].text = m_flybackList[_loc1_][1];
            m_progressList[_loc1_] = m_flybackList[_loc1_][2];
            m_isCancleList[_loc1_] = m_flybackList[_loc1_][3];
            m_redPointList[_loc1_] = m_flybackList[_loc1_][4];
            _loc1_++;
         }
         _loc1_ = 1;
         while(_loc1_ < 5)
         {
            m_redPoint[_loc1_ - 1].visible = false;
            if(m_roleIdList[_loc1_ - 1])
            {
               m_vecChannelBtn[_loc1_].enabled = true;
            }
            else
            {
               m_vecChannelBtn[_loc1_].enabled = false;
               m_otherName[_loc1_ - 1].text = "暂未邀请";
            }
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_mcHadList[_loc1_].visible = false;
            _loc1_++;
         }
         this.updateRedPoint();
         if(m_channel == 0)
         {
            if(InviteFriendsControl.getInstance().isFlyback)
            {
               if(InviteFriendsControl.getInstance().taskNum)
               {
                  m_MyTask.visible = true;
                  m_flybackState.visible = false;
                  m_MyTask.update();
               }
               else
               {
                  m_MyTask.visible = false;
                  m_flybackState.visible = true;
                  m_flybackState.gotoAndStop(2);
               }
            }
            else
            {
               m_MyTask.visible = false;
               m_flybackState.visible = true;
               m_flybackState.gotoAndStop(1);
            }
            m_OtherTask.visible = false;
            m_theme.gotoAndStop(1);
         }
         else
         {
            if(m_flybackList[m_channel - 1])
            {
               m_OtherTask.visible = true;
               m_btnCancle.enabled = m_isCancleList[m_channel - 1];
               updateReward();
            }
            else
            {
               m_OtherTask.visible = false;
            }
            m_MyTask.visible = false;
            m_flybackState.visible = false;
            m_theme.gotoAndStop(2);
         }
      }
      
      private function updateRedPoint() : void
      {
         var _loc3_:int = 0;
         var _loc5_:Array = null;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc5_ = [];
            _loc1_ = 0;
            if(m_redPointList[_loc3_])
            {
               _loc5_ = m_redPointList[_loc3_];
            }
            _loc1_ = int(m_progressList[_loc3_]);
            _loc2_ = 0;
            _loc4_ = 0;
            while(_loc4_ < 5)
            {
               if(_loc1_ >= rewardTageList[_loc4_])
               {
                  _loc2_ = _loc4_ + 1;
               }
               _loc4_++;
            }
            m_redPoint[_loc3_].visible = _loc2_ - _loc5_.length > 0;
            _loc5_ = [];
            _loc1_ = 0;
            _loc2_ = 0;
            _loc3_++;
         }
         m_myRedPoint.visible = InviteFriendsControl.getInstance().taskRedPoints != 0;
      }
      
      private function updateReward() : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         var _loc2_:int = int(m_progressList[m_channel - 1]);
         if(_loc2_ == 0)
         {
            m_mcPercentage.htmlText = "<font color=\'#AD5539\'>0</font>";
         }
         else
         {
            m_mcPercentage.htmlText = "<font color=\'#AD5539\'>" + _loc2_ + "</font>";
         }
         if(_loc2_ >= magnifying)
         {
            m_mcPercentage.htmlText = "<font color=\'#AD5539\'>" + magnifying + "</font>";
         }
         m_mcProgress.gotoAndStop(int(_loc2_ / magnifying * 100));
         var _loc1_:Array = m_redPointList[m_channel - 1];
         m_txtHad.htmlText = "<font size=\'18\'>" + m_redPointList[m_channel - 1].length + "</font>";
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            switch(_loc1_[_loc3_][0])
            {
               case rewardTageList[0]:
                  m_mcHadList[0].visible = true;
                  break;
               case rewardTageList[1]:
                  m_mcHadList[1].visible = true;
                  break;
               case rewardTageList[2]:
                  m_mcHadList[2].visible = true;
                  break;
               case rewardTageList[3]:
                  m_mcHadList[3].visible = true;
                  break;
               case rewardTageList[4]:
                  m_mcHadList[4].visible = true;
            }
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            if(rewardTageList[_loc3_] > _loc2_)
            {
               m_gridList[_loc3_].enabled = false;
               m_tageList[_loc3_].gotoAndStop(1);
               m_gridList[_loc3_].buttonMode = false;
            }
            else
            {
               m_gridList[_loc3_].enabled = true;
               m_tageList[_loc3_].gotoAndStop(2);
               m_gridList[_loc3_].buttonMode = true;
            }
            _loc3_++;
         }
      }
   }
}

