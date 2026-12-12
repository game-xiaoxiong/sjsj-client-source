package func.destinyTrial
{
   import Loading.LoadingConf;
   import control.MoneyControl;
   import control.prompt.PromptWindowControl;
   import data.propData.PropBaseData;
   import data.versionData.Version;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.soulWalked.SoulSelectGrid;
   import net.protocol.destinyTrial.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.movieClip.F_soulFrame;
   import uiComponent.text.F_label;
   import uiComponent.text.F_textInput;
   import utils.StringUtil;
   
   public class DestinyTrialOpenPanel extends CommonWindow
   {
      
      private static var OPEN_DESC:Array = ["","超值开启","高级开启"];
      
      private var m_mcPreview:MovieClip;
      
      private var m_mcOpenFlag:MovieClip;
      
      private var m_btnGoOpen:SimpleButton;
      
      private var m_btnLevelUp:SimpleButton;
      
      private var m_btnReset:SimpleButton;
      
      private var m_txtPos:F_textInput;
      
      private var m_normalVec:Vector.<F_absGrid>;
      
      private var m_rareVec:Vector.<F_absGrid>;
      
      private var m_txtName:F_label;
      
      private var m_txtDesc:F_label;
      
      private var m_txtDiscount1:F_label;
      
      private var m_txtDiscount2:F_label;
      
      private var m_mcOpen:MovieClip;
      
      private var m_btnOpenSuper:SimpleButton;
      
      private var m_btnOpenSenior:SimpleButton;
      
      private var m_txtDesc1:F_label;
      
      private var m_txtDesc2:F_label;
      
      private var m_txtSuper:F_label;
      
      private var m_txtSenior:F_label;
      
      private var m_mcPrice1:MovieClip;
      
      private var m_mcPrice2:MovieClip;
      
      private var m_txtPrice1:F_label;
      
      private var m_txtPrice2:F_label;
      
      private var m_txtReward:F_label;
      
      private var m_mcBg:MovieClip;
      
      private var m_mcAvatar:MovieClip;
      
      private var m_avatar:F_soulFrame;
      
      private var m_index:int = 1;
      
      private var m_cost:int;
      
      private var m_openType:int;
      
      private var m_mcSkinDesc:MovieClip;
      
      private var m_avatarRes:String = "";
      
      private var _slot:SoulSelectGrid;
      
      private var m_curSlot:SoulSelectGrid;
      
      public function DestinyTrialOpenPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         this.x = 130;
         this.y = 70;
         m_mcBg = m_mainView["fla_mcBg"] as MovieClip;
         m_mcBg.gotoAndStop(m_index);
         m_mcAvatar = m_mainView["fla_mcAvatarHolder"] as MovieClip;
         m_avatar = new F_soulFrame(m_mcAvatar,true);
         m_mcPreview = m_mainView["fla_mcPreview"] as MovieClip;
         m_mcOpenFlag = m_mcPreview["fla_mcOpenFlag"] as MovieClip;
         m_mcOpenFlag.visible = false;
         m_mcSkinDesc = m_mainView["fla_mcSkinDesc"] as MovieClip;
         m_mcSkinDesc.visible = false;
         m_txtName = new F_label(m_mcSkinDesc["fla_txtName"]);
         m_txtDesc = new F_label(m_mcSkinDesc["fla_txtDesc"]);
         m_txtPos = new F_textInput(m_mcSkinDesc["fla_txtPos"]);
         m_btnGoOpen = m_mcPreview["fla_btnOpen"] as SimpleButton;
         m_btnLevelUp = m_mcPreview["fla_btnLevelUp"] as SimpleButton;
         m_txtDiscount2 = new F_label(m_mcPreview["fla_txtDiscount2"]);
         m_txtDiscount2.visible = false;
         m_btnReset = m_mcSkinDesc["fla_btnReset"] as SimpleButton;
         m_btnGoOpen.addEventListener("click",this.gotoBtnOnClick);
         m_btnLevelUp.addEventListener("click",this.levelUpBtnOnClick);
         m_txtPos.visible = false;
         m_btnReset.visible = false;
         if(LoadingConf.g_insideVer || !LoadingConf.g_releaseVer || Version.getVersionName() == "?v=null")
         {
            m_btnReset.addEventListener("click",this.resetBtnOnClick);
            m_txtPos.visible = true;
            m_btnReset.visible = true;
         }
         m_normalVec = new Vector.<F_absGrid>();
         m_rareVec = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ < 11)
         {
            if(_loc1_ < 6)
            {
               m_normalVec.push(new F_absGrid(_loc1_,m_mcPreview["fla_mcNoramItem" + _loc1_]));
            }
            m_rareVec.push(new F_absGrid(_loc1_,m_mcPreview["fla_mcRareItem" + _loc1_]));
            _loc1_++;
         }
         m_mcOpen = m_mainView["fla_mcOpen"] as MovieClip;
         m_txtSuper = new F_label(m_mcOpen["fla_txtSuper"]);
         m_txtSenior = new F_label(m_mcOpen["fla_txtSenior"]);
         m_txtDesc1 = new F_label(m_mcOpen["fla_txtDesc1"]);
         m_txtDesc2 = new F_label(m_mcOpen["fla_txtDesc2"]);
         m_txtDiscount1 = new F_label(m_mcOpen["fla_txtDiscount1"]);
         m_txtDiscount1.visible = false;
         m_mcPrice1 = m_mcOpen["fla_mcPrice1"];
         m_mcPrice2 = m_mcOpen["fla_mcPrice2"];
         m_txtPrice1 = new F_label(m_mcPrice1["fla_txtPrice"]);
         m_txtPrice2 = new F_label(m_mcPrice2["fla_txtPrice"]);
         m_mcPrice1.visible = false;
         m_mcPrice2.visible = false;
         m_txtReward = new F_label(m_mcOpen["fla_txtReward"]);
         m_btnOpenSuper = m_mcOpen["fla_btnSuper"] as SimpleButton;
         m_btnOpenSenior = m_mcOpen["fla_btnSenior"] as SimpleButton;
         m_btnOpenSuper.addEventListener("click",onBtnSuperClicked);
         m_btnOpenSenior.addEventListener("click",onBtnSeniorClicked);
         m_mcOpen.visible = false;
      }
      
      private function resetBtnOnClick(param1:MouseEvent) : void
      {
         var _loc2_:Array = null;
         if(m_txtPos.text != "")
         {
            _loc2_ = m_txtPos.text.split(",");
            if(_loc2_ && _loc2_.length > 1)
            {
               m_avatar.setAvatar(m_avatarRes,int(_loc2_[0]),int(_loc2_[1]));
            }
         }
      }
      
      private function gotoBtnOnClick(param1:MouseEvent) : void
      {
         DestinyTrialControl.getInstance().openBuyPanel();
      }
      
      private function levelUpBtnOnClick(param1:MouseEvent) : void
      {
         var _loc2_:int = DestinyTrialControl.getInstance().getLevelUpCost();
         if(MoneyControl.getInstance().gold < _loc2_)
         {
            PromptControl.getInstance().autoDestroyText("元宝不足");
            return;
         }
         var _loc4_:String = "";
         _loc4_ = "是否花费" + _loc2_ + "元宝升级为高级开启，马上获得5个试炼经验包（价值340元宝）和价值388元宝大礼包？";
         var _loc3_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc4_,"系统提示",4);
         _loc3_.yesLabel = "确定";
         _loc3_.noLabel = "取消";
         _loc3_.yesCallBack = doLevelUp;
         PromptWindowControl.getInstance().prompt(_loc3_);
      }
      
      private function doLevelUp() : void
      {
         Send.sendLevelUpDestinyTrial();
      }
      
      public function set openIndex(param1:int) : void
      {
         this.m_index = param1;
      }
      
      private function setView() : void
      {
         this.m_mcBg.gotoAndStop(this.m_index);
         this.m_mcPreview.visible = this.m_index == 1;
         this.m_mcOpen.visible = this.m_index == 2;
      }
      
      private function onBtnSuperClicked(param1:MouseEvent) : void
      {
         m_cost = int(DestinyTrialControl.getInstance().destinyTrialCfg["OpenCost"]);
         if(DestinyTrialControl.getInstance().lastOpenType > 0)
         {
            m_cost = int(DestinyTrialControl.getInstance().destinyTrialCfg["RenewOpenCost"]);
         }
         m_openType = 1;
         doOpen();
      }
      
      private function onBtnSeniorClicked(param1:MouseEvent) : void
      {
         m_cost = int(DestinyTrialControl.getInstance().destinyTrialCfg["SeniorOpenCost"]);
         if(DestinyTrialControl.getInstance().lastOpenType > 0)
         {
            m_cost = int(DestinyTrialControl.getInstance().destinyTrialCfg["RenewSeniorOpenCost"]);
         }
         m_openType = 2;
         doOpen();
      }
      
      private function doOpen() : void
      {
         if(MoneyControl.getInstance().gold < m_cost)
         {
            PromptControl.getInstance().autoDestroyText("元宝不足");
            return;
         }
         var _loc2_:String = "确定花费" + m_cost + "元宝进行珍藏试炼吗?";
         if(m_openType == 2)
         {
            _loc2_ += "（包含赠送价值388元宝的大礼包、价值340元宝的5个试炼经验包）";
         }
         var _loc1_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc2_,"系统提示",4);
         _loc1_.yesLabel = "确定";
         _loc1_.noLabel = "取消";
         _loc1_.yesCallBack = doSend;
         PromptWindowControl.getInstance().prompt(_loc1_);
      }
      
      private function doSend() : void
      {
         Send.sendOpenDestinyTrial(m_openType);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "DestinyTrialOpen_RES";
         mainViewClass = "SJ_DestinyTrialOpen";
      }
      
      private function onSlotClickHandler(param1:MouseEvent) : void
      {
         if(param1)
         {
            _slot = param1.currentTarget as SoulSelectGrid;
         }
         else if(m_curSlot)
         {
            m_curSlot.selected = false;
         }
         m_curSlot = _slot;
         m_curSlot.selected = true;
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         this.visible = false;
      }
      
      private function closeClickOK() : void
      {
         super.windowClose();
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
      
      public function refresh() : void
      {
         var _loc6_:String = null;
         var _loc1_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:Array = null;
         var _loc5_:Array = null;
         setView();
         updateBigReward();
         var _loc2_:Object = DestinyTrialControl.getInstance().destinyTrialCfg;
         if(_loc2_)
         {
            m_txtName.text = _loc2_["SkinName"];
            m_txtDesc.text = _loc2_["SkinDescription"];
            _loc6_ = "";
            _loc1_ = (_loc2_["Unlock"] as String).split("\\n");
            _loc4_ = 0;
            while(_loc4_ < _loc1_.length)
            {
               _loc6_ += _loc1_[_loc4_] + "\n";
               _loc4_++;
            }
            m_txtDesc1.text = _loc6_;
            m_txtDesc2.text = _loc6_;
            if(DestinyTrialControl.getInstance().lastOpenType > 0)
            {
               m_txtSuper.text = _loc2_["RenewOpenCost"];
               m_txtSenior.text = _loc2_["RenewSeniorOpenCost"];
            }
            else
            {
               m_txtSuper.text = _loc2_["OpenCost"];
               m_txtSenior.text = _loc2_["SeniorOpenCost"];
            }
            if(m_avatarRes == "")
            {
               _loc3_ = StringUtil.extractStringToArray(_loc2_["AvaterParam"],";");
               _loc5_ = (_loc3_[0] as String).split(",");
               if(_loc5_)
               {
                  m_avatarRes = _loc5_[0];
                  m_avatar.setAvatar(_loc5_[0],int(_loc5_[1]),int(_loc5_[2]));
               }
            }
         }
         this.m_mcOpenFlag.visible = DestinyTrialControl.getInstance().openType == 2;
         this.m_btnGoOpen.visible = DestinyTrialControl.getInstance().openType == 0;
         this.m_btnLevelUp.visible = false;
         this.m_txtPrice1.text = _loc2_["OpenCost"];
         this.m_txtPrice2.text = _loc2_["SeniorOpenCost"];
         m_txtReward.text = "赠送价值388元宝的礼包";
      }
      
      public function updateBigReward() : void
      {
         updateRewardList(DestinyTrialControl.getInstance().normalBigRewardList,m_normalVec);
         updateRewardList(DestinyTrialControl.getInstance().rareBigRewardList,m_rareVec);
      }
      
      private function updateRewardList(param1:Vector.<PropBaseData>, param2:Vector.<F_absGrid>) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            if(param1[_loc3_])
            {
               param2[_loc3_].addOrUpdateIcon(param1[_loc3_]);
            }
            _loc3_++;
         }
      }
   }
}

