package newFunc.musicSetting
{
   import Loading.AdvertiseControl;
   import control.prompt.PromptWindowControl;
   import cookie.CacheData;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import net.protocol.logon.Send;
   import render.role.PlayerFashion;
   import soundPlayer.BackGroundSound;
   import soundPlayer.EffectSoundControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.checkBox.CheckBoxProxy;
   import uiComponent.text.F_playerName;
   import wx.events.ItemClickEvent;
   
   public class MusicSettingPanel extends CommonWindow
   {
      
      private var m_btnMusic:CheckBoxProxy;
      
      private var m_btnMusicEff:CheckBoxProxy;
      
      private var m_buttonUpWindow:CheckBoxProxy;
      
      private var m_tabBar:F_tabBar;
      
      private var m_selectBGM:int = 1;
      
      private var m_btnNew:F_button;
      
      private var m_btnOld:F_button;
      
      private var m_selectMode:int = 0;
      
      private var m_window:Boolean;
      
      private var m_playerFashion:PlayerFashion;
      
      private var m_txtPlayerName:F_playerName;
      
      private var m_mc1:MovieClip;
      
      private var m_txtTip:TextField;
      
      private var m_btnBind:SimpleButton;
      
      private var m_btnReward:F_button;
      
      private var m_btnShowReward:SimpleButton;
      
      private var m_rewardArr:Array = [[12058,1],[42,2],[12033,3],[12077,4],[12037,5]];
      
      private var m_btnTel:SimpleButton;
      
      public function MusicSettingPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnMusic = new CheckBoxProxy(m_mainView["fla_mcMusic"]);
         m_btnMusic.select = CacheData.getInstance().CloseSoundState;
         m_btnMusicEff = new CheckBoxProxy(m_mainView["fla_mcMusicEff"]);
         m_btnMusicEff.select = CacheData.getInstance().CloseSoundEffState;
         m_buttonUpWindow = new CheckBoxProxy(m_mainView["fla_mcupWindow"]);
         m_buttonUpWindow.select = MusicSettingControl.getInstance().upWindowMode;
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnBGM1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnBGM2"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnBGM3"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_btnNew = new F_button(m_mainView["fla_btnNew"]);
         m_btnOld = new F_button(m_mainView["fla_btnOld"]);
         m_playerFashion = new PlayerFashion();
         m_playerFashion.setNationIconVisible(false);
         m_playerFashion.reset(GameData.me);
         m_playerHolder = m_mainView["fla_mcPlayerHead"]["fla_mcPlayerHeadHolder"];
         m_playerHolder.addChild(m_playerFashion);
         m_txtPlayerName = new F_playerName(m_mainView["fla_textPlayerName"] as TextField);
         m_txtPlayerName.showFrame = true;
         m_txtPlayerName.update(GameData.me);
         m_btnBind = m_mainView["fla_btnBindPhone"];
         m_btnReward = new F_button(m_mainView["fla_btnReward"]);
         m_mc1 = m_mainView["fla_mc1"];
         m_txtTip = m_mainView["fla_txtTip"];
         m_btnShowReward = m_mainView["fla_mc1"]["fla_btnTip"];
         m_btnBind.addEventListener("click",onBindClick);
         m_btnReward.addEventListener("click",onRewardClick);
         m_btnShowReward.addEventListener("click",onShowRewardClick);
         m_btnBind.visible = false;
         m_btnReward.visible = false;
         m_btnNew.addEventListener("click",onNewClick);
         m_btnOld.addEventListener("click",onOldClick);
         m_btnMusic.addEventListener("click",onMusicBtnClick);
         m_btnMusicEff.addEventListener("click",onMusicEffBtnClick);
         m_buttonUpWindow.addEventListener("click",onUpWindowBtnClick);
         m_btnTel = m_mainView["fla_btnTel"];
         m_btnTel.addEventListener("click",onTelClick);
         if(GameData.me.isBind == 0)
         {
            MusicSettingControl.getInstance().requestBind();
         }
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_selectBGM = this.m_tabBar.selectIndex;
         this.updateBGM();
      }
      
      private function onTelClick(param1:MouseEvent) : void
      {
         MusicSettingControl.getInstance().openPhonePanel();
      }
      
      private function onBindClick(param1:MouseEvent) : void
      {
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack("绑定成功后请刷新界面领取奖励","提示",1);
         _loc2_.yesLabel = "知道了";
         PromptWindowControl.getInstance().prompt(_loc2_);
         navigateToURL(new URLRequest("https://u.4399.com/profile/security.html"),"_blank");
      }
      
      private function onRewardClick(param1:MouseEvent) : void
      {
         Send.sendBindRewardMsg();
      }
      
      private function onShowRewardClick(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc7_:Array = null;
         var _loc6_:PropBaseData = null;
         var _loc5_:int = 0;
         var _loc2_:Vector.<PropBaseData> = new Vector.<PropBaseData>();
         _loc3_ = 0;
         while(_loc3_ < m_rewardArr.length)
         {
            _loc7_ = m_rewardArr[_loc3_];
            _loc6_ = GameData.g_propList.getProp(_loc7_[0]);
            if(_loc6_)
            {
               _loc6_.curHeapNum = _loc7_[1];
               _loc2_.push(_loc6_);
            }
            _loc3_++;
         }
         var _loc4_:PromptMsgCanCallBack = new PromptMsgCanCallBack("","可获得以下奖励",1);
         _loc4_.yesLabel = "知道了";
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc4_.pustProp(_loc2_[_loc5_]);
            _loc5_++;
         }
         PromptWindowControl.getInstance().prompt(_loc4_);
      }
      
      private function onNewClick(param1:MouseEvent) : void
      {
         if(this.m_selectMode != 1)
         {
            this.m_selectMode = 1;
            this.saveMode();
         }
      }
      
      private function onOldClick(param1:MouseEvent) : void
      {
         if(this.m_selectMode != 0)
         {
            this.m_selectMode = 0;
            this.saveMode();
         }
      }
      
      private function onMusicSelectBtnClick(param1:MouseEvent) : void
      {
         if(m_btnMusicSelect.select)
         {
            GameData.g_musicSelect = 1;
         }
         else
         {
            GameData.g_musicSelect = 0;
         }
         CacheData.getInstance().MusicSelectState = m_btnMusicSelect.select;
         BackGroundSound.getInstance().playMusic(GameData.g_musicList[GameData.g_musicSelect]);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "MusicSetting";
         mainViewClass = "MusicSettingPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         this.update();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         this.update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         this.update();
      }
      
      private function onMusicBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = !m_btnMusic.select;
         CacheData.getInstance().CloseSoundState = m_btnMusic.select;
         BackGroundSound.getInstance().openOrCloseMusic(_loc2_);
      }
      
      private function onMusicEffBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = !m_btnMusicEff.select;
         CacheData.getInstance().CloseSoundEffState = m_btnMusicEff.select;
         EffectSoundControl.getInstance().openOrCloseMusic(_loc2_);
      }
      
      private function onUpWindowBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         m_window = !m_buttonUpWindow.select;
         if(m_window)
         {
            _loc2_ = 0;
         }
         else
         {
            _loc2_ = 1;
         }
         MusicSettingControl.getInstance().upWindowMode = _loc2_;
         MusicSettingControl.getInstance().requestWindow(_loc2_);
      }
      
      public function update() : void
      {
         m_selectMode = MusicSettingControl.getInstance().taoYuanMode;
         updateBtnMode();
         if(GameData.me.isBind)
         {
            m_txtTip.htmlText = "<font color=\'#00FF00\'>已绑定</font>";
            m_btnBind.visible = false;
            m_btnReward.visible = true;
            m_btnReward.enabled = true;
            if(GameData.me.bindReward == 1)
            {
               m_btnReward.enabled = false;
               m_txtTip.htmlText = "<font color=\'#FF0000\'>已领取</font>";
            }
         }
         else
         {
            m_btnBind.visible = true;
         }
         m_btnTel.visible = MusicSettingControl.getInstance().currentPhone != "";
         MusicSettingControl.getInstance().updatePhonePanel();
      }
      
      private function updateBGM() : void
      {
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_selectBGM);
         switch(m_selectBGM - 1)
         {
            case 0:
               MusicSettingControl.getInstance().currentBgmIndex = 0;
               BackGroundSound.getInstance().playMusic(GameData.g_musicList[0]);
               break;
            case 1:
               MusicSettingControl.getInstance().currentBgmIndex = 1;
               BackGroundSound.getInstance().playMusic(GameData.g_musicList[1]);
               break;
            case 2:
               MusicSettingControl.getInstance().currentBgmIndex = 2;
               BackGroundSound.getInstance().playMusic(GameData.g_musicList[2]);
         }
      }
      
      private function updateBtnMode() : void
      {
         this.m_btnNew.selected = this.m_selectMode == 1;
         this.m_btnOld.selected = this.m_selectMode == 0;
      }
      
      private function saveMode() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         updateBtnMode();
         if(MusicSettingControl.getInstance().taoYuanMode != this.m_selectMode)
         {
            _loc2_ = "重登后即可切换为旧桃源村，是否马上重新登录?";
            if(this.m_selectMode == 1)
            {
               _loc2_ = "重登后即可切换为新桃源村，是否马上重新登录?";
            }
            _loc1_ = new PromptMsgCanCallBack(_loc2_,"系统提示",1,okCallBack);
            _loc1_.noCallBack = noCallBack;
            PromptWindowControl.getInstance().prompt(_loc1_);
         }
      }
      
      private function noCallBack() : void
      {
         this.update();
      }
      
      private function okCallBack() : void
      {
         trace("okCallBackokCallBack");
         Send.sendSaveSceneMode(m_selectMode);
         setTimeout(function():void
         {
            AdvertiseControl.returnLogin();
         },1000);
      }
   }
}

