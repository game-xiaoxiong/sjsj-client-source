package func.theRevenant
{
   import control.data.DataMonsterControl;
   import control.load.ResetBitmap;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.map.MonsterInfo;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.hotBloodFight.HotBloodFightControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.DateManage;
   import wx.events.ItemClickEvent;
   
   public class TheRevenantPanel extends CommonWindow
   {
      
      private var m_currentPage:int = 1;
      
      private var m_tabBar:F_tabBar;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_btnShop:SimpleButton;
      
      private var m_btnRank:SimpleButton;
      
      private var m_btnShare:SimpleButton;
      
      private var m_btnGiveUp:SimpleButton;
      
      private var m_btnFight:SimpleButton;
      
      private var m_btnFightOther:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_mcProgress:MovieClip;
      
      private var m_mcPercentage:TextField;
      
      private var m_imgBoss:MovieClip;
      
      private var m_imgReset:ResetBitmap;
      
      private var m_mcBossState:MovieClip;
      
      private var m_mcNotFoundBoss:MovieClip;
      
      private var m_mcBossQuality:MovieClip;
      
      private var m_mcQuality:MovieClip;
      
      private var m_txtName:TextField;
      
      private var m_mcDMG:MovieClip;
      
      private var m_mcDMGType:MovieClip;
      
      private var m_txtDMG:TextField;
      
      private var m_mcShared:MovieClip;
      
      private var m_txtMaterial1:TextField;
      
      private var m_txtMaterial2:TextField;
      
      private var m_mcCall:MovieClip;
      
      private var m_btnCallNormal:SimpleButton;
      
      private var m_btnCallGold:SimpleButton;
      
      private var m_txtCostNormal:TextField;
      
      private var m_txtCostGold:TextField;
      
      private var m_txtFightCount:TextField;
      
      private var m_mcNotFoundMy:MovieClip;
      
      private var m_mcNotFoundVec:Vector.<MovieClip>;
      
      private var m_mcRun:MovieClip;
      
      private var m_txtRunTime:TextField;
      
      private var m_icon1:F_absGrid;
      
      private var m_icon2:F_absGrid;
      
      private var m_icon3:F_absGrid;
      
      private var m_icon4:F_absGrid;
      
      private var m_txtDate:TextField;
      
      private var m_mcAvatarHolder:MovieClip;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_mcAvatarVec:Vector.<MovieClip>;
      
      private var m_resetVec:Vector.<ResetBitmap>;
      
      private var m_mcFindNameVec:Vector.<MovieClip>;
      
      private var m_findList:Array = [];
      
      private var m_currentShareData:Array = [];
      
      private var m_txtProtect:TextField;
      
      public function TheRevenantPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc6_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btnMy"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn0"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn2"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         var _loc9_:SimpleButton = m_mainView["fla_btn0"];
         _loc9_.addEventListener("mouseOver",onMouseOver);
         _loc9_.addEventListener("mouseOut",onMouseOut);
         var _loc7_:SimpleButton = m_mainView["fla_btn1"];
         _loc7_.addEventListener("mouseOver",onMouseOver2);
         _loc7_.addEventListener("mouseOut",onMouseOut2);
         var _loc11_:SimpleButton = m_mainView["fla_btn2"];
         _loc11_.addEventListener("mouseOver",onMouseOver3);
         _loc11_.addEventListener("mouseOut",onMouseOut3);
         m_currentPage = 1;
         m_btnHelp = m_mainView["fla_btnHelp"];
         m_btnHelp.addEventListener("click",onBtnHelp);
         m_btnShop = m_mainView["fla_btnShop"];
         m_btnShop.addEventListener("click",onBtnShop);
         m_btnRank = m_mainView["fla_btnRank"];
         m_btnRank.addEventListener("click",onBtnRank);
         m_btnShare = m_mainView["fla_btnShare"];
         m_btnShare.addEventListener("click",onBtnShare);
         m_btnShare.visible = false;
         m_btnGiveUp = m_mainView["fla_btnGiveUp"];
         m_btnGiveUp.addEventListener("click",onBtnGiveUp);
         m_btnGiveUp.visible = false;
         m_btnFight = m_mainView["fla_btnFight"];
         m_btnFight.addEventListener("click",onBtnFight);
         m_btnFightOther = m_mainView["fla_btnFightOthers"];
         m_btnFightOther.addEventListener("click",onBtnFightOther);
         m_mcProgress = m_mainView["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_mcProgress.visible = false;
         m_mcPercentage = m_mcProgress["fla_mcPercentage"];
         m_mcBossState = m_mainView["fla_mcBossState"];
         m_mcNotFoundBoss = m_mcBossState["fla_txtNotFoundBoss"];
         m_mcNotFoundBoss.gotoAndStop(1);
         m_mcBossQuality = m_mainView["fla_mcBossQuality"];
         m_mcBossQuality.visible = false;
         m_mcQuality = m_mcBossQuality["fla_mcQuality"];
         m_mcQuality.gotoAndStop(1);
         m_txtName = m_mcBossQuality["fla_txtName"];
         m_mcDMG = m_mainView["fla_mcDMG"];
         m_mcDMG.visible = false;
         m_mcDMGType = m_mcDMG["fla_mcType"];
         m_mcDMGType.gotoAndStop(1);
         m_txtDMG = m_mcDMG["fla_txtDMG"];
         m_mcShared = m_mainView["fla_mcShared"];
         m_mcShared.visible = false;
         m_txtMaterial1 = m_mainView["fla_txtMaterial1"];
         m_txtMaterial2 = m_mainView["fla_txtMaterial2"];
         m_mcCall = m_mainView["fla_mcCall"];
         m_btnCallNormal = m_mcCall["fla_btnCallNormal"];
         m_btnCallNormal.addEventListener("click",onBtnCallNormal);
         m_btnCallGold = m_mcCall["fla_btnCallGold"];
         m_btnCallGold.addEventListener("click",onBtnCallGold);
         m_txtCostNormal = m_mcCall["fla_txtCostNormal"];
         m_txtCostGold = m_mcCall["fla_txtCostGold"];
         m_txtFightCount = m_mainView["fla_txtFightCount"];
         m_txtProtect = m_mainView["fla_txtProtect"];
         m_mcNotFoundMy = m_mainView["fla_mcMyNotFind"];
         m_mcNotFoundMy.mouseEnabled = false;
         m_mcRun = m_mainView["fla_mcRunTime"];
         m_mcRun.visible = false;
         m_txtRunTime = m_mcRun["fla_txtTime"];
         m_soulAvatar = new ResetBitmap();
         m_mcAvatarHolder = m_mainView["fla_mcMyFind"];
         m_mcAvatarHolder.mouseEnabled = false;
         m_mcAvatarHolder.addChild(this.m_soulAvatar);
         m_soulAvatar.x = 5;
         m_soulAvatar.y = 4;
         m_mcNotFoundVec = new Vector.<MovieClip>();
         m_mcAvatarVec = new Vector.<MovieClip>();
         m_resetVec = new Vector.<ResetBitmap>();
         m_mcFindNameVec = new Vector.<MovieClip>();
         _loc6_ = 0;
         while(_loc6_ < 3)
         {
            m_mcNotFoundVec.push(m_mainView["fla_mcNotFind" + _loc6_]);
            m_mcNotFoundVec[_loc6_].mouseEnabled = false;
            m_resetVec.push(new ResetBitmap());
            m_resetVec[_loc6_].x = 5;
            m_resetVec[_loc6_].y = 4;
            m_mcAvatarVec.push(m_mainView["fla_mcOtherFind" + _loc6_]);
            m_mcAvatarVec[_loc6_].addChild(this.m_resetVec[_loc6_]);
            m_mcAvatarVec[_loc6_].mouseEnabled = false;
            m_mcFindNameVec.push(m_mainView["fla_mcOtherName" + _loc6_]);
            m_mcFindNameVec[_loc6_].visible = false;
            _loc6_++;
         }
         m_imgBoss = m_mainView["fla_imgBoss"];
         m_imgReset = new ResetBitmap();
         m_imgBoss.addChild(m_imgReset);
         m_icon1 = new F_absGrid(0,m_mainView["fla_mcIcon1"]);
         var _loc2_:PropBaseData = GameData.g_propList.getProp(23063);
         m_icon1.addOrUpdateIcon(_loc2_);
         m_icon2 = new F_absGrid(0,m_mainView["fla_mcIcon2"]);
         var _loc8_:PropBaseData = GameData.g_propList.getProp(23064);
         m_icon2.addOrUpdateIcon(_loc8_);
         m_icon3 = new F_absGrid(0,m_mainView["fla_mcIcon3"]);
         m_icon3.addOrUpdateIcon(_loc2_);
         m_icon4 = new F_absGrid(0,m_mainView["fla_mcIcon4"]);
         m_icon4.addOrUpdateIcon(_loc8_);
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByActId(84);
         var _loc10_:String = _loc1_["Param4"];
         var _loc5_:Array = _loc10_.split(";");
         _loc3_ = [];
         _loc4_ = [];
         _loc3_ = _loc5_[0].split(",");
         _loc4_ = _loc5_[1].split(",");
         m_txtDate = m_mainView["fla_txtDate"];
         m_txtDate.text = _loc3_[0] + "." + _loc3_[1] + "~" + _loc4_[0] + "." + _loc4_[1];
         this.initTip();
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         update();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         m_findList = TheRevenantControl.getInstance().m_FindList;
         m_mcCall.visible = m_currentPage == 1;
         m_txtMaterial1.text = TheRevenantControl.getInstance().getMaterialNum(1);
         m_txtMaterial2.text = TheRevenantControl.getInstance().getMaterialNum(2);
         m_txtFightCount.text = "挑战次数:" + (3 - TheRevenantControl.getInstance().m_fightCount) + "/3";
         m_txtProtect.text = "高级召唤  " + (4 - TheRevenantControl.getInstance().m_urProtect) + "  次内必出UR品质荒神";
         m_txtProtect.visible = true;
         this.resetUI();
         if(m_currentPage > 1)
         {
            m_mcNotFoundBoss.gotoAndStop(2);
            m_mcDMGType.gotoAndStop(2);
            m_txtFightCount.text = "协助次数:" + (3 - TheRevenantControl.getInstance().m_fightOtherCount) + "/3";
            m_txtProtect.visible = false;
         }
         this.myFind();
         this.friendFind();
      }
      
      public function resetUI() : void
      {
         m_mcBossState.visible = true;
         m_mcNotFoundBoss.gotoAndStop(1);
         m_mcDMGType.gotoAndStop(1);
         m_mcShared.visible = false;
         m_btnShare.visible = false;
         m_btnGiveUp.visible = false;
         m_mcDMG.visible = false;
         m_mcProgress.visible = false;
         m_mcRun.visible = false;
         m_mcBossQuality.visible = false;
         m_soulAvatar.getBitmapDataByStr("");
      }
      
      public function myFind() : void
      {
         var _loc1_:Object = null;
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         var _loc7_:String = null;
         var _loc4_:MonsterInfo = null;
         m_imgReset.getBitmapDataByStr("");
         var _loc5_:Array = TheRevenantControl.getInstance().m_currentBossData;
         if(_loc5_.length > 0 && _loc5_[0] != 0)
         {
            _loc1_ = TheRevenantControl.getInstance().getBossDataById(_loc5_[0]);
            if(m_currentPage == 1)
            {
               m_mcBossState.visible = false;
               m_mcShared.visible = _loc5_[4] == 1;
               m_btnShare.visible = _loc5_[4] == 0;
               m_mcDMG.visible = true;
               m_txtDMG.text = _loc5_[2];
               m_mcProgress.visible = true;
               _loc6_ = (int(_loc5_[1] - _loc5_[2])) / _loc5_[1] * 100;
               m_mcProgress.gotoAndStop(_loc6_);
               m_mcPercentage.text = "HP:" + (int(_loc5_[1] - _loc5_[2])) + "/" + _loc5_[1];
               m_mcRun.visible = true;
               _loc3_ = int(_loc5_[3]);
               _loc8_ = DateManage.getInstance().getTime().time / 1000;
               _loc2_ = _loc3_ - _loc8_;
               _loc7_ = DateManage.getInstance().getTimeEnd(_loc2_);
               m_txtRunTime.text = _loc7_ + "后逃走";
               if(_loc1_ != null)
               {
                  _loc4_ = DataMonsterControl.getInstance().getMonInfo(int(_loc1_["BossId"]));
                  m_txtName.text = _loc4_.name;
                  m_mcBossQuality.visible = true;
                  this.updateCurrentBossQuality(_loc1_);
                  m_imgReset.getBitmapDataByStr(_loc1_["BigImage"]);
               }
            }
            if(_loc1_ != null)
            {
               m_soulAvatar.getBitmapDataByStr(_loc1_["Image"]);
            }
         }
         m_btnFight.visible = m_currentPage == 1;
      }
      
      public function friendFind() : void
      {
         var _loc6_:int = 0;
         var _loc3_:TextField = null;
         var _loc5_:int = 0;
         var _loc9_:int = 0;
         var _loc4_:Object = null;
         _loc3_ = null;
         var _loc1_:Object = null;
         var _loc7_:MonsterInfo = null;
         var _loc11_:int = 0;
         var _loc8_:int = 0;
         var _loc13_:int = 0;
         var _loc2_:int = 0;
         var _loc12_:String = null;
         _loc6_ = 0;
         while(_loc6_ < 3)
         {
            m_resetVec[_loc6_].getBitmapDataByStr("");
            _loc3_ = m_mcFindNameVec[_loc6_]["fla_txtOtherName"];
            _loc3_.text = "暂无好友分享";
            _loc6_++;
         }
         m_currentShareData = [];
         var _loc10_:Array = TheRevenantControl.getInstance().m_FindList;
         if(_loc10_.length > 0)
         {
            if(this.m_currentPage > 1)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc10_.length)
               {
                  m_currentShareData = _loc10_[this.m_currentPage - 2];
                  _loc5_++;
               }
            }
            _loc9_ = 0;
            while(_loc9_ < _loc10_.length)
            {
               _loc4_ = TheRevenantControl.getInstance().getBossDataById(_loc10_[_loc9_][1]);
               m_resetVec[_loc9_].getBitmapDataByStr(_loc4_["Image"]);
               _loc3_ = m_mcFindNameVec[_loc9_]["fla_txtOtherName"];
               _loc3_.text = _loc10_[_loc9_][5];
               _loc9_++;
            }
         }
         m_btnFightOther.visible = m_currentPage != 1;
         if(m_currentShareData != null && m_currentShareData.length > 0 && m_currentShareData[1] != 0)
         {
            _loc1_ = TheRevenantControl.getInstance().getBossDataById(m_currentShareData[1]);
            if(_loc1_ != null)
            {
               _loc7_ = DataMonsterControl.getInstance().getMonInfo(int(_loc1_["BossId"]));
               m_txtName.text = _loc7_.name;
               m_mcBossState.visible = false;
               m_mcBossQuality.visible = true;
               m_mcDMG.visible = true;
               m_txtDMG.text = m_currentShareData[3];
               m_mcProgress.visible = true;
               _loc11_ = (int(m_currentShareData[2] - m_currentShareData[3])) / m_currentShareData[2] * 100;
               m_mcProgress.gotoAndStop(_loc11_);
               m_mcPercentage.text = "HP:" + (int(m_currentShareData[2] - m_currentShareData[3])) + "/" + m_currentShareData[2];
               m_mcRun.visible = true;
               _loc8_ = int(m_currentShareData[4]);
               _loc13_ = DateManage.getInstance().getTime().time / 1000;
               _loc2_ = _loc8_ - _loc13_;
               _loc12_ = DateManage.getInstance().getTimeEnd(_loc2_);
               if(_loc2_ > 0)
               {
                  m_txtRunTime.text = _loc12_ + "后逃走";
               }
               else
               {
                  m_txtRunTime.text = "";
               }
               m_imgReset.getBitmapDataByStr(_loc1_["BigImage"]);
               m_btnGiveUp.visible = true;
               this.updateCurrentBossQuality(_loc1_);
            }
         }
      }
      
      private function onBtnCallNormal(param1:MouseEvent) : void
      {
         var _prompt1:PromptMsgCanCallBack;
         var _data:Object;
         var _monInfo:MonsterInfo;
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var _prompt2:PromptMsgCanCallBack;
         var evt:MouseEvent = param1;
         var confirmClickCancel:* = function():void
         {
            TheRevenantSend.requestCallBoss(1);
         };
         var confirmClickCancel1:* = function():void
         {
            var _loc2_:MonsterInfo = null;
            var _loc5_:String = null;
            var _loc3_:PromptMsgCanCallBack = null;
            var _loc4_:Array = TheRevenantControl.getInstance().m_currentBossData;
            var _loc1_:Object = TheRevenantControl.getInstance().getBossDataById(_loc4_[0]);
            if(_loc1_["Quality"] == "SR" || _loc1_["Quality"] == "SSR" || _loc1_["Quality"] == "UR")
            {
               _loc2_ = DataMonsterControl.getInstance().getMonInfo(int(_loc1_["BossId"]));
               _loc5_ = "现有的" + _loc1_["Quality"] + "荒神【" + _loc2_.name + "】，将被新召唤的荒神替换，是否确认召唤？";
               _loc3_ = new PromptMsgCanCallBack(_loc5_,"系统提示",4,confirmClickCancel);
               _loc3_.yesLabel = "确认";
               _loc3_.isSingle = false;
               PromptWindowControl.getInstance().prompt(_loc3_);
            }
            else
            {
               TheRevenantSend.requestCallBoss(1);
            }
         };
         var _currentBossInfo:Array = TheRevenantControl.getInstance().m_currentBossData;
         if(_currentBossInfo.length > 0 && _currentBossInfo[0] != 0)
         {
            if(3 - TheRevenantControl.getInstance().m_fightCount <= 0)
            {
               _prompt1 = new PromptMsgCanCallBack("今日剩余挑战次数不足，是否确认继续进行召唤？","系统提示",4,confirmClickCancel1);
               PromptWindowControl.getInstance().prompt(_prompt1);
            }
            else
            {
               _data = TheRevenantControl.getInstance().getBossDataById(_currentBossInfo[0]);
               if(_data["Quality"] == "SR" || _data["Quality"] == "SSR" || _data["Quality"] == "UR")
               {
                  _monInfo = DataMonsterControl.getInstance().getMonInfo(int(_data["BossId"]));
                  _str = "现有的" + _data["Quality"] + "荒神【" + _monInfo.name + "】，将被新召唤的荒神替换，是否确认召唤？";
                  _prompt = new PromptMsgCanCallBack(_str,"系统提示",4,confirmClickCancel);
                  _prompt.yesLabel = "确认";
                  PromptWindowControl.getInstance().prompt(_prompt);
               }
               else
               {
                  TheRevenantSend.requestCallBoss(1);
               }
            }
         }
         else if(3 - TheRevenantControl.getInstance().m_fightCount <= 0)
         {
            _prompt2 = new PromptMsgCanCallBack("今日剩余挑战次数不足，是否确认继续进行召唤？","系统提示",4,confirmClickCancel);
            PromptWindowControl.getInstance().prompt(_prompt2);
         }
         else
         {
            TheRevenantSend.requestCallBoss(1);
         }
      }
      
      private function onBtnCallGold(param1:MouseEvent) : void
      {
         var _prompt1:PromptMsgCanCallBack;
         var _data:Object;
         var _monInfo:MonsterInfo;
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var _prompt2:PromptMsgCanCallBack;
         var evt:MouseEvent = param1;
         var confirmClickCancel:* = function():void
         {
            TheRevenantSend.requestCallBoss(2);
         };
         var confirmClickCancel1:* = function():void
         {
            var _loc2_:MonsterInfo = null;
            var _loc5_:String = null;
            var _loc3_:PromptMsgCanCallBack = null;
            var _loc4_:Array = TheRevenantControl.getInstance().m_currentBossData;
            var _loc1_:Object = TheRevenantControl.getInstance().getBossDataById(_loc4_[0]);
            if(_loc1_["Quality"] == "SR" || _loc1_["Quality"] == "SSR" || _loc1_["Quality"] == "UR")
            {
               _loc2_ = DataMonsterControl.getInstance().getMonInfo(int(_loc1_["BossId"]));
               _loc5_ = "现有的" + _loc1_["Quality"] + "荒神【" + _loc2_.name + "】，将被新召唤的荒神替换，是否确认召唤？";
               _loc3_ = new PromptMsgCanCallBack(_loc5_,"系统提示",4,confirmClickCancel);
               _loc3_.yesLabel = "确认";
               _loc3_.isSingle = false;
               PromptWindowControl.getInstance().prompt(_loc3_);
            }
            else
            {
               TheRevenantSend.requestCallBoss(2);
            }
         };
         var _currentBossInfo:Array = TheRevenantControl.getInstance().m_currentBossData;
         if(_currentBossInfo.length > 0 && _currentBossInfo[0] != 0)
         {
            if(3 - TheRevenantControl.getInstance().m_fightCount <= 0)
            {
               _prompt1 = new PromptMsgCanCallBack("今日剩余挑战次数不足，是否确认继续进行召唤？","系统提示",4,confirmClickCancel1);
               PromptWindowControl.getInstance().prompt(_prompt1);
            }
            else
            {
               _data = TheRevenantControl.getInstance().getBossDataById(_currentBossInfo[0]);
               if(_data["Quality"] == "SR" || _data["Quality"] == "SSR" || _data["Quality"] == "UR")
               {
                  _monInfo = DataMonsterControl.getInstance().getMonInfo(int(_data["BossId"]));
                  _str = "现有的" + _data["Quality"] + "荒神【" + _monInfo.name + "】，将被新召唤的荒神替换，是否确认召唤？";
                  _prompt = new PromptMsgCanCallBack(_str,"系统提示",4,confirmClickCancel);
                  _prompt.yesLabel = "确认";
                  PromptWindowControl.getInstance().prompt(_prompt);
               }
               else
               {
                  TheRevenantSend.requestCallBoss(2);
               }
            }
         }
         else if(3 - TheRevenantControl.getInstance().m_fightCount <= 0)
         {
            _prompt2 = new PromptMsgCanCallBack("今日剩余挑战次数不足，是否确认继续进行召唤？","系统提示",4,confirmClickCancel);
            PromptWindowControl.getInstance().prompt(_prompt2);
         }
         else
         {
            TheRevenantSend.requestCallBoss(2);
         }
      }
      
      private function onBtnHelp(param1:MouseEvent) : void
      {
         TheRevenantControl.getInstance().openHelpPanel();
      }
      
      private function onBtnShop(param1:MouseEvent) : void
      {
         TheRevenantControl.getInstance().openShopPanel("WILD_HUNTER");
      }
      
      private function onBtnRank(param1:MouseEvent) : void
      {
         HotBloodFightControl.getInstance().openRankPanel();
      }
      
      private function onBtnShare(param1:MouseEvent) : void
      {
         TheRevenantControl.getInstance().openSharePanel();
      }
      
      private function onBtnGiveUp(param1:MouseEvent) : void
      {
         var _monInfo:MonsterInfo;
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var evt:MouseEvent = param1;
         var confirmClickCancel:* = function():void
         {
            TheRevenantSend.requestGiveUpBoss(m_currentShareData[0]);
         };
         var _data:Object = TheRevenantControl.getInstance().getBossDataById(m_currentShareData[1]);
         if(_data["Quality"] == "SR" || _data["Quality"] == "SSR" || _data["Quality"] == "UR")
         {
            _monInfo = DataMonsterControl.getInstance().getMonInfo(int(_data["BossId"]));
            _str = "确认放生" + _data["Quality"] + "荒神【" + _monInfo.name + "】吗？放生后，现有品质的荒神将会消失，是否确认？";
            _prompt = new PromptMsgCanCallBack(_str,"系统提示",4,confirmClickCancel);
            _prompt.yesLabel = "确认";
            PromptWindowControl.getInstance().prompt(_prompt);
         }
         else
         {
            TheRevenantSend.requestGiveUpBoss(m_currentShareData[0]);
         }
      }
      
      private function onBtnFight(param1:MouseEvent) : void
      {
         var _loc2_:Array = TheRevenantControl.getInstance().m_currentBossData;
         if(_loc2_.length > 0 && _loc2_[0] == 0)
         {
            PromptControl.getInstance().autoDestroyText("暂无荒神可挑战");
            return;
         }
         TheRevenantSend.requestBossPass(0);
      }
      
      private function onBtnFightOther(param1:MouseEvent) : void
      {
         if(m_currentShareData == null || int(m_currentShareData[0]) == 0)
         {
            PromptControl.getInstance().autoDestroyText("暂无可协助挑战的荒神");
            return;
         }
         var _loc2_:int = int(m_currentShareData[0]);
         TheRevenantSend.requestBossPass(_loc2_);
      }
      
      private function updateCurrentBossQuality(param1:Object) : void
      {
         switch(param1["Quality"])
         {
            case "N":
               m_mcQuality.gotoAndStop(1);
               break;
            case "R":
               m_mcQuality.gotoAndStop(2);
               break;
            case "UR":
               m_mcQuality.gotoAndStop(3);
               break;
            case "SR":
               m_mcQuality.gotoAndStop(4);
               break;
            case "SSR":
               m_mcQuality.gotoAndStop(5);
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         var _loc3_:Array = null;
         var _loc2_:TextField = null;
         if(m_findList.length > 0)
         {
            _loc3_ = m_findList[0];
            if(_loc3_ != null)
            {
               _loc2_ = m_mcFindNameVec[0]["fla_txtOtherName"];
               _loc2_.text = _loc3_[5];
            }
         }
         m_mcFindNameVec[0].visible = true;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_mcFindNameVec[0].visible = false;
      }
      
      private function onMouseOver2(param1:MouseEvent) : void
      {
         var _loc3_:Array = null;
         var _loc2_:TextField = null;
         if(m_findList.length > 0)
         {
            _loc3_ = m_findList[1];
            if(_loc3_ != null)
            {
               _loc2_ = m_mcFindNameVec[1]["fla_txtOtherName"];
               _loc2_.text = _loc3_[5];
            }
         }
         m_mcFindNameVec[1].visible = true;
      }
      
      private function onMouseOut2(param1:MouseEvent) : void
      {
         m_mcFindNameVec[1].visible = false;
      }
      
      private function onMouseOver3(param1:MouseEvent) : void
      {
         var _loc3_:Array = null;
         var _loc2_:TextField = null;
         if(m_findList.length > 0)
         {
            _loc3_ = m_findList[2];
            if(_loc3_ != null)
            {
               _loc2_ = m_mcFindNameVec[2]["fla_txtOtherName"];
               _loc2_.text = _loc3_[5];
            }
         }
         m_mcFindNameVec[2].visible = true;
      }
      
      private function onMouseOut3(param1:MouseEvent) : void
      {
         m_mcFindNameVec[2].visible = false;
      }
      
      private function initTip() : void
      {
         m_tip = new F_itemTip(m_mainView["fla_btnTip"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>活动规则：</font>\n<font color=\'#00FF00\'>1.</font>使用通灵玉玦和血魂玉璧可召唤荒神。挑战后可获得战功，用于荣誉商店兑换奖励。\n<font color=\'#00FF00\'>2.</font>荒神共分为<font color=\'#FFFF00\'>N、R、SR、SSR、UR </font>5个品质，每个品质对应的击杀战功为：N(100)、R(150)、SR(200)、SSR(250)、UR(300)。\n<font color=\'#00FF00\'>3.</font>通灵玉玦可随机召唤出N(15%)、R(40%)、SR(35%)、SSR(10%)品质的荒神。血魂玉璧可随机召唤出SR(45%)、SSR(35%)、UR(20%)品质的荒神。\n<font color=\'#00FF00\'>4.</font>每次只能存在一只由自己召唤的荒神，召唤新荒神将替换当前存在的荒神。\n<font color=\'#00FF00\'>5.</font>召唤出的荒神存在时间有限，倒计时结束会自动逃离。\n<font color=\'#00FF00\'>6.</font>每日登录可获得5块通灵玉玦，1块血魂玉璧，记得上线召唤荒神噢~\n<font color=\'#00FF00\'>分享规则：</font>\n<font color=\'#00FF00\'>1.</font>可将自己召唤的荒神分享给一位好友，每只荒神仅能分享一次，一名好友每天只能被分享一次。\n<font color=\'#00FF00\'>2.</font>好友协助挑战被分享的荒神时，双方均可获得部分战功。\n<font color=\'#00FF00\'>3.</font>玩家最多可同时接受其他玩家分享的3只荒神。接受数量达上限后，将无法继续接受新的分享。\n<font color=\'#00FF00\'>4.</font>玩家可以主动放生由其他玩家分享给自己的荒神。\n<font color=\'#00FF00\'>挑战规则：</font>\n<font color=\'#00FF00\'>1.</font>每次进入立即扣除1次挑战次数。\n<font color=\'#00FF00\'>2.</font>成功击杀荒神，可获得全额击杀战功。否则根据伤害百分比，结算对应比例的击杀战功。每次挑战至少可获得10%击杀战功作为保底奖励。\n<font color=\'#00FF00\'>3.</font>挑战和协助次数每日重置，未使用的次数不会累计。\n<font color=\'#00FF00\'>4.</font>每日可挑战自己召唤的荒神3次，可协助好友分享的荒神3次。\n<font color=\'#00FF00\'>5.</font>每次荒神挑战限时<font color=\'#FFFF00\'>90</font>秒。\n";
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TheRevenantPanel";
         mainViewClass = "SJ_TheRevenantPanel_Main";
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

