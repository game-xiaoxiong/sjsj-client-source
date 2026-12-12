package ui.otherPlayerInfo
{
   import animation.ITween;
   import cfg.Global;
   import cfg.constCFG;
   import control.gp.GPControl;
   import control.load.IProxyMsg;
   import control.load.IResetResourceWithProgress;
   import control.load.ResetBitmap;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.ui.ChatMessageControl;
   import data.GameData;
   import data.PlayerData;
   import data.medal.MedalItemData;
   import data.medal.MedalModel;
   import data.otherPlayerInfo.OtherPlayerInfoModel;
   import data.propData.PropBaseData;
   import data.soul.SoulAttrData;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import func.mallActivity.tryFashion.MallTryConfirmControl;
   import net.protocol.chat.Send;
   import net.protocol.handBook.Send;
   import render.role.PlayerFashion;
   import ui.mainUI.CompeteLevelIcon;
   import ui.prompt.PromptControl;
   import ui.soul.soulForce.ElementIcon;
   import ui.soul.soulInfo.AttrGraphics;
   import ui.uiLoad.UILoadControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_mcButton;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.text.F_playerName;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import wx.core.UIComponent;
   
   public class OtherPlayerPanel extends UIComponent implements IResetResourceWithProgress, ITween
   {
      
      private static const MAX_HP:int = 0;
      
      private static const MAX_MP:int = 1;
      
      private static const ATK:int = 2;
      
      private static const DEF:int = 3;
      
      private static const CRITICAL:int = 4;
      
      private static const PARRY:int = 5;
      
      private static const TEN:int = 6;
      
      private static const HIT:int = 7;
      
      public static const FILTER_GREY_COLOR:Array = [new ColorMatrixFilter([0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0])];
      
      private const TabName:Array = ["role","soul","medal"];
      
      private var m_tip:F_itemTip;
      
      private var m_otherPlayerInfo:MovieClip;
      
      private var m_completed:Boolean;
      
      private var m_closeBtn:F_button;
      
      private var m_roleView:MovieClip;
      
      private var m_medalView:MovieClip;
      
      private var m_tabBar:F_tabBar;
      
      private var m_medalBtn:F_button;
      
      private var m_roleBtn:F_button;
      
      private var m_soulBtn:F_button;
      
      private var m_mcCompeteLevel:CompeteLevelIcon;
      
      private var m_chatBtn:F_button;
      
      private var m_AddBtn:F_button;
      
      private var m_vitBar:MovieClip;
      
      private var m_mcGPIconHolder:MovieClip;
      
      private var m_mcGPIconHolderButton:F_mcButton;
      
      private var m_GPIconBitmap:ResetBitmap;
      
      private var m_txtName:F_playerName;
      
      private var m_roleArr:Vector.<F_absGrid>;
      
      private var m_playerHolder:MovieClip;
      
      private var m_player:PlayerFashion;
      
      private var m_oneSoulView:MovieClip;
      
      private var m_infoBitMapHolder:MovieClip;
      
      private var m_attrGraphics:AttrGraphics;
      
      private var m_infoBitMap:ResetBitmap;
      
      private var m_headBitMapHolder:MovieClip;
      
      private var m_headBitMap:ResetBitmap;
      
      private var m_headLevel:TextField;
      
      private var m_level:TextField;
      
      private var m_equipVect:Vector.<F_label>;
      
      private var m_combatEff:F_label;
      
      private var m_combat:int;
      
      private var m_soulAttr:Array = new Array(0,0,0,0,0,0,0,0);
      
      private var m_skillAttrAdd:Array = new Array(0,0,0,0,0,0,0,0);
      
      private var m_skillAttrMul:Array = new Array(0,0,0,0,0,0,0,0);
      
      private var attrMaxObj:SoulAttrData;
      
      private var maxPro:Array = new Array(0,0,0,0,0,0,0,0);
      
      private var m_pre:F_button;
      
      private var m_next:F_button;
      
      private var m_medalCur:F_absGrid;
      
      private var m_medalGroup:MovieClip;
      
      private var m_medalName:F_label;
      
      private var m_medalDesc:F_label;
      
      private var m_medalNum1:F_label;
      
      private var m_medalNum2:F_label;
      
      private var m_medal0:F_absGrid;
      
      private var m_medal1:F_absGrid;
      
      private var m_medal2:F_absGrid;
      
      private var m_medal3:F_absGrid;
      
      private var m_medal4:F_absGrid;
      
      private var m_medals:Array;
      
      private var m_medals2:Array;
      
      private var m_medalRec0:F_absGrid;
      
      private var m_medalRec1:F_absGrid;
      
      private var m_medalRec2:F_absGrid;
      
      private var m_propData:PropBaseData;
      
      private var m_pageSize:int = 5;
      
      private var m_curPage:int;
      
      private var m_pageCount:int;
      
      private var gettedMedal:Array;
      
      private var newMedal:Array;
      
      private var m_qualityHolder:MovieClip;
      
      private var m_qualityIcon:ResetBitmap;
      
      private var m_elementIcon:ElementIcon;
      
      private var m_equipIconView:MovieClip;
      
      private var m_buyFashion:SimpleButton;
      
      private var m_viewHandBook:SimpleButton;
      
      private var m_tipsBtn:SimpleButton;
      
      private var m_selectSoulForcePos:int = 1;
      
      public function OtherPlayerPanel()
      {
         super();
         init();
      }
      
      private function init() : void
      {
      }
      
      public function openInit() : void
      {
         if(!this.m_otherPlayerInfo)
         {
            Global.g_ResourcesManager.loadingSwf("OtherUI_RES",this);
            UILoadControl.getInstance().target = this;
         }
      }
      
      public function onProgress(param1:Number) : void
      {
         UILoadControl.getInstance().onProgress(param1,this);
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         if(!m_otherPlayerInfo)
         {
            m_otherPlayerInfo = Global.g_ResourcesManager.getResForDisObj("SJ_OtherPlayerInfo_Main") as MovieClip;
            m_otherPlayerInfo.x = 310;
            m_otherPlayerInfo.y = 10;
            addChildAt(m_otherPlayerInfo,0);
            if(m_otherPlayerInfo)
            {
               m_otherPlayerInfo.addFrameScript(m_otherPlayerInfo.totalFrames - 1,onMovieComplete);
            }
         }
         UILoadControl.getInstance().onComplete(this);
      }
      
      private function onMovieComplete() : void
      {
         setCompleted();
      }
      
      public function setCompleted() : void
      {
         var _loc1_:int = 0;
         if(!m_otherPlayerInfo)
         {
            return;
         }
         m_closeBtn = new F_button(m_otherPlayerInfo["fla_btnClose"]);
         m_vitBar = m_otherPlayerInfo["fla_mcVit"] as MovieClip;
         m_vitBar.visible = false;
         m_txtName = new F_playerName(m_otherPlayerInfo["f_txtName"]);
         m_tipsBtn = m_otherPlayerInfo["fla_btnTips"] as SimpleButton;
         m_tip = new F_itemTip(m_tipsBtn);
         m_tip.tipWidth = 130;
         m_mcGPIconHolder = m_otherPlayerInfo["fla_mcGPIconHolder"] as MovieClip;
         m_mcGPIconHolderButton = new F_mcButton(m_mcGPIconHolder,[new GlowFilter(16776960)]);
         m_mcGPIconHolderButton.buttonMode = true;
         m_roleView = m_otherPlayerInfo["fla_mcRoleView"] as MovieClip;
         m_roleView.visible = false;
         m_buyFashion = m_roleView["fla_btnBuy"] as SimpleButton;
         m_equipIconView = m_otherPlayerInfo["fla_mcEquipGripView"] as MovieClip;
         m_equipIconView.visible = false;
         m_medalView = m_otherPlayerInfo["fla_mcMedalView"] as MovieClip;
         m_medalView.visible = false;
         m_oneSoulView = m_otherPlayerInfo["fla_mcOneSoulView"] as MovieClip;
         m_oneSoulView.visible = false;
         m_infoBitMapHolder = m_oneSoulView["fla_mcAttrHolder"];
         this.m_infoBitMap = new ResetBitmap();
         this.m_attrGraphics = new AttrGraphics();
         this.m_infoBitMapHolder.addChild(m_attrGraphics);
         m_headBitMapHolder = m_oneSoulView["fla_mcSoulSlot1"]["fla_mcAvatarHolder"];
         this.m_headBitMap = new ResetBitmap();
         this.m_headBitMapHolder.addChild(m_headBitMap);
         m_headLevel = m_oneSoulView["fla_mcSoulSlot1"]["fla_textLevel"];
         m_headLevel.filters = ColorTool.BLACK_BORDER;
         m_level = m_oneSoulView["fla_textSoulLevel"];
         m_qualityHolder = m_oneSoulView["fla_mcQualityIcon"];
         m_qualityIcon = new ResetBitmap();
         m_qualityHolder.addChild(m_qualityIcon);
         m_elementIcon = new ElementIcon();
         m_elementIcon.y = 45;
         m_qualityHolder.addChild(m_elementIcon);
         m_equipVect = new Vector.<F_label>();
         m_equipVect.push(new F_label(m_oneSoulView["fla_textAtk"]));
         m_equipVect.push(new F_label(m_oneSoulView["fla_textDef"]));
         m_equipVect.push(new F_label(m_oneSoulView["fla_textCritival"]));
         m_equipVect.push(new F_label(m_oneSoulView["fla_textParry"]));
         m_equipVect.push(new F_label(m_oneSoulView["fla_textTen"]));
         m_equipVect.push(new F_label(m_oneSoulView["fla_textHit"]));
         m_combatEff = new F_label(m_oneSoulView["fla_textCombatEff"]);
         m_viewHandBook = m_oneSoulView["fla_btnViewHandBook"] as SimpleButton;
         m_roleArr = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 8)
         {
            m_roleArr.push(new F_absGrid(constCFG.Suit_Id_Map[_loc1_ - 1],m_equipIconView["fla_mcEquipmentSlot" + _loc1_]));
            _loc1_++;
         }
         m_playerHolder = m_roleView["fla_mcPlayerHolder"];
         m_player = new PlayerFashion();
         m_player.setNationIconPosition(-58,-24);
         m_playerHolder.addChild(m_player);
         m_chatBtn = new F_button(m_roleView["fla_btnChat"]);
         m_AddBtn = new F_button(m_roleView["fla_btnAdd"]);
         m_mcCompeteLevel = new CompeteLevelIcon(m_roleView["fla_mcBtnCompeteLevel"] as MovieClip);
         m_roleBtn = new F_button(m_otherPlayerInfo["fla_btnTabRole"]);
         m_roleBtn.name = TabName[0];
         m_soulBtn = new F_button(m_otherPlayerInfo["fla_btnTabSoul"]);
         m_soulBtn.name = TabName[1];
         m_medalBtn = new F_button(m_otherPlayerInfo["fla_btnTabMedal"]);
         m_medalBtn.name = TabName[2];
         m_tabBar = new F_tabBar();
         m_tabBar.pushButton(m_roleBtn);
         m_tabBar.pushButton(m_soulBtn);
         m_tabBar.pushButton(m_medalBtn);
         m_tabBar.addEventListener("itemClick",onTabClick);
         m_tabBar.selectIndex = 1;
         initMedalView();
         initListener();
         m_completed = true;
         m_buyFashion.addEventListener("click",onBuyOtherFashion);
         updateInfo();
      }
      
      private function initListener() : void
      {
         m_closeBtn.addEventListener("click",closePanel);
         m_mcGPIconHolderButton.addEventListener("click",onGPClick);
         m_chatBtn.addEventListener("click",onCha);
         m_AddBtn.addEventListener("click",onAddFriend);
         m_viewHandBook.addEventListener("click",onViewHandBook);
      }
      
      private function onViewHandBook(param1:MouseEvent) : void
      {
         net.protocol.handBook.Send.requestOthersHandBookInfo(OtherPlayerInfoModel.getInstance().role.id);
      }
      
      private function onAddFriend(param1:MouseEvent) : void
      {
         net.protocol.chat.Send.findFriendByName(OtherPlayerInfoModel.getInstance().role.name);
      }
      
      private function onCha(param1:MouseEvent) : void
      {
         var _loc2_:PlayerData = OtherPlayerInfoModel.getInstance().role;
         OtherPlayerInfoControl.getInstance().showPlayerInfo(_loc2_,1);
         ChatMessageControl.getInstance().openWindow(_loc2_.name,_loc2_.id);
         this.closePanel();
      }
      
      public function updateInfo() : void
      {
         this.resetPalyerAttribute(OtherPlayerInfoModel.getInstance().role,OtherPlayerInfoModel.getInstance().role.vipStatus);
         this.resetMedalInfo(OtherPlayerInfoModel.getInstance().gettedMedalIds,OtherPlayerInfoModel.getInstance().newMedalIds);
         this.resetSoulInfo(OtherPlayerInfoModel.getInstance().soul);
      }
      
      public function updateSportsInfo(param1:int, param2:int) : void
      {
      }
      
      private function updateSuitIcon(param1:PlayerData) : void
      {
         var _loc3_:F_absGrid = null;
         var _loc2_:int = 0;
         var _loc4_:PropBaseData = null;
         var _loc5_:int = 0;
         for each(_loc3_ in m_roleArr)
         {
            switch(int(_loc3_.gridID) - 7)
            {
               case 0:
                  _loc2_ = int(param1.suitHeadId);
                  break;
               case 1:
                  _loc2_ = int(param1.suitSoulId);
                  break;
               case 2:
                  _loc2_ = int(param1.suitWeaponId);
                  break;
               case 3:
                  _loc2_ = int(param1.suitBackId);
                  break;
               case 13:
                  _loc2_ = int(param1.suiteFace);
                  break;
               case 14:
                  _loc2_ = int(param1.suiteTrousers);
                  break;
               case 15:
                  _loc2_ = int(param1.suiteShoes);
                  break;
               case 16:
                  _loc2_ = int(param1.suiteBackground);
            }
            if(MallDataControl.getInstance().getMallDataById(_loc2_))
            {
               _loc5_++;
            }
            if(_loc2_ == 0)
            {
               _loc3_.addOrUpdateIcon(null);
            }
            else
            {
               _loc4_ = GameData.g_propList.getProp(_loc2_);
               _loc3_.addOrUpdateIcon(_loc4_);
            }
         }
         if(_loc5_ > 0)
         {
            this.m_buyFashion.visible = true;
         }
         else
         {
            this.m_buyFashion.visible = false;
         }
      }
      
      private function onBuyOtherFashion(param1:MouseEvent) : void
      {
         var _loc6_:F_absGrid = null;
         var _loc5_:int = 0;
         var _loc3_:MallData = null;
         var _loc7_:Vector.<MallData> = new Vector.<MallData>();
         var _loc2_:PlayerData = OtherPlayerInfoModel.getInstance().role;
         if(!_loc2_)
         {
            PromptControl.getInstance().autoDestroyText("玩家不存在");
            return;
         }
         var _loc4_:Boolean = false;
         for each(_loc6_ in m_roleArr)
         {
            switch(int(_loc6_.gridID) - 7)
            {
               case 0:
                  _loc5_ = int(_loc2_.suitHeadId);
                  break;
               case 1:
                  _loc5_ = int(_loc2_.suitSoulId);
                  break;
               case 2:
                  _loc5_ = int(_loc2_.suitWeaponId);
                  break;
               case 3:
                  _loc5_ = int(_loc2_.suitBackId);
                  break;
               case 13:
                  _loc5_ = int(_loc2_.suiteFace);
                  break;
               case 14:
                  _loc5_ = int(_loc2_.suiteTrousers);
                  break;
               case 15:
                  _loc5_ = int(_loc2_.suiteShoes);
                  break;
               case 16:
                  _loc5_ = int(_loc2_.suiteBackground);
            }
            _loc3_ = MallDataControl.getInstance().getMallDataById(_loc5_);
            if(_loc3_)
            {
               _loc7_.push(_loc3_);
            }
            else if(_loc5_ > 0)
            {
               _loc4_ = true;
            }
         }
         if(_loc4_)
         {
            PromptControl.getInstance().autoDestroyText("已经绝版或特殊服装无法购买");
         }
         MallTryConfirmControl.getInstance().openPanelToBuy(_loc7_);
         param1.stopImmediatePropagation();
      }
      
      private function initMedalView() : void
      {
         var _loc1_:int = 0;
         m_pre = new F_button(m_medalView["fla_btnMedalPre"]);
         m_next = new F_button(m_medalView["fla_btnMedalNext"]);
         m_medalCur = new F_absGrid(1,m_medalView["fla_mcMedalCur"]);
         m_medalGroup = m_medalView["fla_mcMedalGroup"] as MovieClip;
         m_medalName = new F_label(m_medalView["fla_mcMedalName"]);
         m_medalDesc = new F_label(m_medalView["fla_mcMedalDesc"]);
         m_medalName.text = "";
         m_medalDesc.text = "";
         m_medalNum1 = new F_label(m_medalView["fla_textMedalNum1"]);
         m_medalNum2 = new F_label(m_medalView["fla_textMedalNum2"]);
         m_medalNum1.text = "";
         m_medalNum2.text = "";
         m_medal0 = new F_absGrid(1,m_medalGroup["fla_mcMedal0"]);
         m_medal1 = new F_absGrid(1,m_medalGroup["fla_mcMedal1"]);
         m_medal2 = new F_absGrid(1,m_medalGroup["fla_mcMedal2"]);
         m_medal3 = new F_absGrid(1,m_medalGroup["fla_mcMedal3"]);
         m_medal4 = new F_absGrid(1,m_medalGroup["fla_mcMedal4"]);
         m_medals = [];
         m_medals.push(m_medal0);
         m_medals.push(m_medal1);
         m_medals.push(m_medal2);
         m_medals.push(m_medal3);
         m_medals.push(m_medal4);
         m_medalRec0 = new F_absGrid(1,m_medalGroup["fla_mcMedalRecent0"]);
         m_medalRec1 = new F_absGrid(1,m_medalGroup["fla_mcMedalRecent1"]);
         m_medalRec2 = new F_absGrid(1,m_medalGroup["fla_mcMedalRecent2"]);
         m_medals2 = [];
         m_medals2.push(m_medal0,m_medal1,m_medal2,m_medal3,m_medal4,m_medalRec0,m_medalRec1,m_medalRec2);
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_medals2[_loc1_].name = _loc1_.toString();
            _loc1_++;
         }
         medalButtonInit();
      }
      
      public function medalButtonInit() : void
      {
         m_pre.addEventListener("click",this.onPre);
         m_next.addEventListener("click",this.onNext);
         m_medal0.addEventListener("click",this.updateCurSlot);
         m_medal1.addEventListener("click",this.updateCurSlot);
         m_medal2.addEventListener("click",this.updateCurSlot);
         m_medal3.addEventListener("click",this.updateCurSlot);
         m_medal4.addEventListener("click",this.updateCurSlot);
         m_medalRec0.addEventListener("click",this.updateCurSlot);
         m_medalRec1.addEventListener("click",this.updateCurSlot);
         m_medalRec2.addEventListener("click",this.updateCurSlot);
      }
      
      public function updateCurSlot(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc5_:* = null;
         var _loc3_:Object = param1.currentTarget;
         if(_loc3_.getGridIcon() == null)
         {
            return;
         }
         var _loc2_:MedalItemData = _loc3_.getGridIcon().absIconData as MedalItemData;
         if(_loc2_ == null)
         {
            return;
         }
         m_medalName.text = _loc2_.name;
         m_medalDesc.text = _loc2_.desc;
         m_medalCur.addOrUpdateIcon(_loc2_);
      }
      
      public function onNext(param1:MouseEvent) : void
      {
         if(this.m_curPage == this.m_pageCount - 1)
         {
            return;
         }
         this.m_curPage++;
         if(this.m_curPage > 0)
         {
            this.m_pre.enabled = true;
         }
         if(this.m_curPage == this.m_pageCount - 1)
         {
            this.m_next.enabled = false;
         }
         renderList();
      }
      
      public function onPre(param1:MouseEvent) : void
      {
         if(this.m_curPage == 0)
         {
            return;
         }
         this.m_curPage--;
         if(this.m_curPage <= 0)
         {
            this.m_pre.enabled = false;
         }
         this.m_next.enabled = true;
         renderList();
      }
      
      private function renderList() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = this.m_curPage * 5;
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            if(_loc1_ < gettedMedal.length)
            {
               m_medals[_loc2_].addOrUpdateIcon(gettedMedal[_loc1_]);
            }
            else
            {
               m_medals[_loc2_].addOrUpdateIcon(null);
            }
            _loc2_++;
            _loc1_++;
         }
      }
      
      private function onTabClick(param1:Event) : void
      {
         m_roleView.visible = false;
         m_equipIconView.visible = false;
         m_oneSoulView.visible = false;
         m_medalView.visible = false;
         switch(m_tabBar.curTabName)
         {
            case TabName[0]:
               m_roleView.visible = true;
               m_equipIconView.visible = true;
               break;
            case TabName[1]:
               m_oneSoulView.visible = true;
               break;
            case TabName[2]:
               m_medalView.visible = true;
         }
      }
      
      public function resetMedalInfo(param1:Array, param2:Array) : void
      {
         if(!m_completed)
         {
            return;
         }
         var _loc3_:int = 0;
         this.newMedal = [];
         this.gettedMedal = [];
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            gettedMedal.push(MedalModel.getInstance().getMedalById(param1[_loc3_]));
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            if(_loc3_ < gettedMedal.length)
            {
               m_medals[_loc3_].addOrUpdateIcon(gettedMedal[_loc3_]);
            }
            else
            {
               m_medals[_loc3_].addOrUpdateIcon(null);
            }
            _loc3_++;
         }
         if(param2[0] > 0)
         {
            this.newMedal.push(MedalModel.getInstance().getMedalById(param2[0]));
            m_medalRec0.addOrUpdateIcon(newMedal[0]);
         }
         else
         {
            m_medalRec0.addOrUpdateIcon(null);
         }
         if(param2[1] > 0)
         {
            this.newMedal.push(MedalModel.getInstance().getMedalById(param2[1]));
            m_medalRec1.addOrUpdateIcon(newMedal[1]);
         }
         else
         {
            m_medalRec1.addOrUpdateIcon(null);
         }
         if(param2[2] > 0)
         {
            this.newMedal.push(MedalModel.getInstance().getMedalById(param2[2]));
            m_medalRec2.addOrUpdateIcon(newMedal[2]);
         }
         else
         {
            m_medalRec2.addOrUpdateIcon(null);
         }
         this.m_pageCount = Math.ceil(this.gettedMedal.length / 5);
         this.m_curPage = 0;
         m_pre.enabled = false;
         if(this.m_pageCount > 1)
         {
            m_next.enabled = true;
         }
         else
         {
            m_next.enabled = false;
         }
         m_medals2[0].dispatchEvent(new MouseEvent("click"));
         updateMedalBtn();
      }
      
      public function updateMedalBtn() : void
      {
         var _loc2_:MedalItemData = null;
         var _loc1_:* = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _loc4_ = int(OtherPlayerInfoModel.getInstance().Point);
         _loc3_ = int(MedalModel.getInstance().getPoint1(_loc4_));
         if(_loc3_ == 0)
         {
            _loc3_ = int(MedalModel.getInstance().getPoint1Top(_loc4_));
         }
         _loc2_ = MedalModel.getInstance().getIcn1(_loc3_).clone();
         _loc2_.nowPoint = _loc4_;
         _loc2_.nexPoint = MedalModel.getInstance().getPoint1Top(_loc4_) - _loc4_;
      }
      
      private function onGPClick(param1:MouseEvent) : void
      {
         this.closePanel();
         GPControl.getInstance().openPanel();
      }
      
      public function updataVip(param1:PlayerData) : void
      {
         if(!this.m_GPIconBitmap)
         {
            this.m_GPIconBitmap = new ResetBitmap();
            this.m_mcGPIconHolder.addChild(this.m_GPIconBitmap);
         }
         this.m_GPIconBitmap.getBitmapDataByStr(GPControl.getInstance().getGPIcon(param1.vipLevel));
         if(!param1.IAmGP)
         {
            this.m_GPIconBitmap.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            this.m_GPIconBitmap.filters = null;
         }
      }
      
      public function resetPalyerAttribute(param1:PlayerData, param2:int) : void
      {
         if(!m_completed)
         {
            return;
         }
         this.updataVip(param1);
         m_txtName.update(param1);
         if(param1.oldName != "")
         {
            m_tip.tipContent = "曾用名：" + param1.oldName;
            this.m_tipsBtn.visible = true;
         }
         else
         {
            this.m_tipsBtn.visible = false;
         }
         m_player.reset(param1);
         updateSuitIcon(param1);
         m_mcCompeteLevel.resetPlayerData(param1);
      }
      
      public function resetSoulInfo(param1:SoulSlotData) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(!m_completed)
         {
            return;
         }
         var _loc4_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(param1.ball.itemId);
         var _loc5_:String = _loc4_.avatarSmall;
         if(param1.ball.soulSkinItem > 0)
         {
            _loc5_ = _loc4_.avatarSmall + "_" + param1.ball.soulSkinItem;
         }
         this.m_headBitMap.getBitmapDataByStr(_loc5_,15);
         this.m_headLevel.text = "Lv." + param1.ball.soulBallLv;
         this.m_level.text = param1.mentalMethodScore.toString();
         m_qualityIcon.getBitmapDataByStr(constCFG.getQualityIcon(param1.ball));
         m_selectSoulForcePos = param1.ball.soulForcePos;
         m_elementIcon.update(param1.ball,m_selectSoulForcePos);
         _loc3_ = 0;
         while(_loc3_ < m_soulAttr.length)
         {
            m_soulAttr[_loc3_] = 0;
            m_skillAttrAdd[_loc3_] = 0;
            m_skillAttrMul[_loc3_] = 0;
            _loc3_++;
         }
         SoulAttrCalculater.getInstance().calcAttr(param1.ball);
         _loc2_ = 0;
         while(_loc2_ <= 7 - 2)
         {
            m_equipVect[_loc2_].text = String(SoulAttrCalculater.getInstance().finalAttrArr[_loc2_ + 2]);
            _loc2_++;
         }
         m_combatEff.text = SoulAttrCalculater.getInstance().combat.toString();
         m_attrGraphics.updateAttr(SoulAttrCalculater.getInstance().finalAttrArr,SoulAttrCalculater.getInstance().equipAttrArr,SoulAttrCalculater.getInstance().maxAttrArr,param1.ball.soulBallLv);
      }
      
      private function getAttrIdx(param1:String) : int
      {
         var _loc2_:int = 0;
         switch(param1)
         {
            case "MAX_HP":
               _loc2_ = 0;
               break;
            case "MAX_MP":
               _loc2_ = 1;
               break;
            case "ATK":
               _loc2_ = 2;
               break;
            case "DEF":
               _loc2_ = 3;
               break;
            case "CRITICAL":
               _loc2_ = 4;
               break;
            case "PARRY":
               _loc2_ = 5;
               break;
            case "TEN":
               _loc2_ = 6;
               break;
            case "HIT":
               _loc2_ = 7;
         }
         return _loc2_;
      }
      
      private function closePanel(param1:Event = null) : void
      {
         OtherPlayerInfoControl.getInstance().closePanel();
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
      }
   }
}

