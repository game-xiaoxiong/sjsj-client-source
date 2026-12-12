package func.changcheng
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.xiLeYuanXiao.SignItem;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import wx.events.ItemClickEvent;
   
   public class ChangChengPanel extends CommonWindow
   {
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_mc3:MovieClip;
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_buildVec:Vector.<BuildItem>;
      
      private var m_signItemVec:Vector.<SignItem>;
      
      private var m_rewardVec:Vector.<RewardItem>;
      
      private var m_birdVec:Vector.<BirdItem>;
      
      private var m_animation:MovieClip;
      
      private var m_mcDetailTip:MovieClip;
      
      private var m_txtDetail1:TextField;
      
      private var m_iconDetail1:F_absGrid;
      
      private var m_icon:F_absGrid;
      
      private var m_mcRedPoint1:MovieClip;
      
      private var m_txtRedPoint1:TextField;
      
      private var m_mcRedPoint2:MovieClip;
      
      private var m_txtRedPoint2:TextField;
      
      private var m_txtHadScore:TextField;
      
      private var m_txtAllScore:TextField;
      
      private var m_btnAdd:SimpleButton;
      
      private var m_btnDonate:SimpleButton;
      
      private var m_txtOnlineTime:TextField;
      
      private var m_tip:F_itemTip;
      
      private var m_data:Object;
      
      public function ChangChengPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn2"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_mc1 = m_mainView["fla_mcPage1"];
         m_mc2 = m_mainView["fla_mcPage2"];
         m_mc3 = m_mainView["fla_mcPage3"];
         m_tip = new F_itemTip(m_mainView["fla_btnTips"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>华诞签程活动规则：</font>\n<font color=\'#00FF00\'>1.</font>每日登录游戏，即可直接领取当天的签到奖励;\n<font color=\'#00FF00\'>2.</font>若错过登录，可通过花费元宝进行补签。\n\n<font color=\'#00FF00\'>锦绣山河活动规则：</font>\n<font color=\'#00FF00\'>1.</font>在线即可领取山河绘笔，与全服玩家共绘祖国山河画卷;\n<font color=\'#00FF00\'>2.</font>全服绘制进度同步，达成目标解锁多重丰厚奖励。";
         m_animation = m_mc1["fla_animationDetail"];
         m_animation.gotoAndStop(1);
         m_animation.visible = false;
         m_mcDetailTip = m_animation["fla_mcDetail"];
         m_txtDetail1 = m_mcDetailTip["fla_txtReward1"];
         m_iconDetail1 = new F_absGrid(0,m_mcDetailTip["fla_mcIcon1"]);
         m_data = ChangChengControl.getInstance().getRewardDataById(1);
         m_buildVec = new Vector.<BuildItem>();
         m_signItemVec = new Vector.<SignItem>();
         m_rewardVec = new Vector.<RewardItem>();
         m_birdVec = new Vector.<BirdItem>();
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_buildVec.push(new BuildItem(m_mc1["fla_mcPoint" + _loc1_],_loc1_ + 1));
            m_signItemVec.push(new SignItem(m_mc3["fla_mcItem" + (_loc1_ + 1)],_loc1_ + 1));
            if(_loc1_ < 4)
            {
               m_rewardVec.push(new RewardItem(m_mc1["fla_mcGird" + _loc1_],_loc1_ + 1));
               if(_loc1_ < 3)
               {
                  m_birdVec.push(new BirdItem(m_mc2["fla_mcItem" + _loc1_],_loc1_ + 1));
               }
            }
            _loc1_++;
         }
         m_icon = new F_absGrid(0,m_mc1["fla_mcIcon"]);
         var _loc2_:PropBaseData = GameData.g_propList.getProp(23029);
         m_icon.addOrUpdateIcon(_loc2_);
         m_txtHadScore = m_mc1["fla_textHaveScore"];
         m_txtHadScore.text = "0";
         m_btnAdd = m_mc1["fla_btnAdd"];
         m_btnAdd.visible = false;
         m_btnAdd.addEventListener("click",onBtnAddClick);
         m_txtAllScore = m_mc1["fla_textAllScore"];
         m_txtAllScore.text = "0";
         m_btnDonate = m_mc1["fla_btnDonate"];
         m_btnDonate.addEventListener("click",onBtnDonateClick);
         m_txtOnlineTime = m_mc1["fla_textOnlineTime"];
         m_txtOnlineTime.text = "0分钟";
         m_mcRedPoint1 = m_mainView["fla_mcRedPoint1"];
         m_txtRedPoint1 = m_mcRedPoint1["fla_txtRedPointCounts"];
         m_mcRedPoint1.visible = false;
         m_mcRedPoint2 = m_mainView["fla_mcRedPoint2"];
         m_txtRedPoint2 = m_mcRedPoint2["fla_txtRedPointCounts"];
         m_mcRedPoint2.visible = false;
      }
      
      private function onBtnDonateClick(param1:MouseEvent) : void
      {
         ChangChengSend.requestDonate();
      }
      
      private function onBtnAddClick(param1:MouseEvent) : void
      {
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         this.update();
      }
      
      public function updateRedPoint(param1:int, param2:int) : void
      {
         m_txtRedPoint1.text = param1;
         m_mcRedPoint1.visible = param1 > 0;
         m_txtRedPoint2.text = param2;
         m_mcRedPoint2.visible = param2 > 0;
      }
      
      public function updateDetailTips(param1:int, param2:Boolean, param3:PropBaseData) : void
      {
         m_animation.visible = param2;
         m_animation.gotoAndStop(param1);
         m_iconDetail1.addOrUpdateIcon(param3);
         m_txtDetail1.text = param3.name;
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_mc1.visible = false;
               m_mc2.visible = false;
               m_mc3.visible = true;
               this.updatePage2();
               break;
            case 1:
               m_mc1.visible = true;
               m_mc2.visible = false;
               m_mc3.visible = false;
               this.updatePage1();
         }
         this.refreshTime();
      }
      
      public function refreshTime() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:Number = ChangChengControl.getInstance().m_onlineTime + ChangChengControl.getInstance().m_deltaTime / 1000;
         var _loc8_:int = Math.floor(_loc1_ / 60);
         var _loc7_:int = Math.floor(_loc1_ % 60);
         var _loc6_:String = "00";
         var _loc2_:String = "00";
         if(_loc8_ < 30)
         {
            if(_loc8_ > 0)
            {
               if(_loc8_.toString().length == 1)
               {
                  _loc6_ = "0" + _loc8_.toString();
               }
               else
               {
                  _loc6_ = _loc8_.toString();
               }
            }
            if(_loc7_ > 0)
            {
               if(_loc7_.toString().length == 1)
               {
                  _loc2_ = "0" + _loc7_.toString();
               }
               else
               {
                  _loc2_ = _loc7_.toString();
               }
            }
            m_txtOnlineTime.text = _loc6_ + ":" + _loc2_;
            trace("今日在线时长 " + _loc6_ + ":" + _loc2_);
            _loc3_ = _loc8_;
         }
         else
         {
            if(ChangChengControl.getInstance().m_onlineRewardList.length >= 4)
            {
               m_txtOnlineTime.text = "奖励已领完";
            }
            else
            {
               m_txtOnlineTime.text = "请及时领取奖励";
            }
            _loc3_ = _loc8_;
         }
         _loc4_ = 0;
         while(_loc4_ < 7)
         {
            m_buildVec[_loc4_].update();
            if(_loc4_ < 4)
            {
               m_rewardVec[_loc4_].SetData(_loc3_);
               m_rewardVec[_loc4_].update(m_data);
            }
            _loc4_++;
         }
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            m_birdVec[_loc5_].update();
            _loc5_++;
         }
      }
      
      private function updatePage1() : void
      {
         m_txtAllScore.text = ChangChengControl.getInstance().m_donatedNum;
         m_txtHadScore.text = ChangChengControl.getInstance().m_gongxunNum;
      }
      
      private function updatePage2() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            m_signItemVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ChangChengPanel";
         mainViewClass = "SJ_CHANGCHENG_Main";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
   }
}

