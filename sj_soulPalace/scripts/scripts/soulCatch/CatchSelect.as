package soulCatch
{
   import animation.ITween;
   import cfg.Global;
   import cfg.constCFG;
   import cfg.staticCFG;
   import control.load.ResetBitmap;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.hunterSoul.HunterDataModel;
   import data.propData.NewPropDataList;
   import data.propData.PropBaseData;
   import data.soul.CatchData;
   import data.soul.SoulSlotXmlData;
   import event.LocalEvent;
   import event.SoulPalaceEvent;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import module.ModuleManager;
   import module.StaticModule;
   import net.LearnSkillSend;
   import soulCatch.base.PromptMsgKillSoul;
   import soulCatch.base.SoulSmallSlotView;
   import ui.WindowNotClose;
   import ui.activity.PromptMsgCanCallBack;
   import ui.setting.value.GameSetMemoryData;
   import ui.soul.AbsSoulSlot;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.movieClip.F_soulFrame;
   import uiComponent.text.F_label;
   
   public class CatchSelect extends WindowNotClose implements ITween
   {
      
      public static var m_currSlot:AbsSoulSlot;
      
      public static var g_mySoul:CatchData;
      
      public static var m_soulSlotData:CatchData;
      
      public static var Result:Array = ["","icon_rank_f","icon_rank_f","icon_rank_c","icon_rank_b","icon_rank_a","icon_rank_s","icon_rank_ss"];
      
      private var m_dataList:Vector.<CatchData>;
      
      private var m_currTime:int;
      
      private var m_interval:int;
      
      private var m_description1:F_label;
      
      private var m_description2:F_label;
      
      private var m_name:F_label;
      
      private var m_mcTravelerHint:MovieClip;
      
      private var m_mcResultHolder:MovieClip;
      
      private var m_resultBitmap:ResetBitmap;
      
      private var m_backGround:MovieClip;
      
      private var m_soulContainer:MovieClip;
      
      private var m_buttonEff:MovieClip;
      
      private var m_degreeBar:MovieClip;
      
      private var m_otherSoulName:F_label;
      
      private var m_otherSoulLevel:F_label;
      
      private var m_otherSoul:F_soulFrame;
      
      private var m_hunterRes:Bitmap;
      
      private var m_soulSlotView:SoulSmallSlotView;
      
      private var m_closeBtn:F_button;
      
      private var m_enter:F_button;
      
      private var m_huntSoul:F_button;
      
      private var m_buyToken:F_button;
      
      private var m_tokenExist:int;
      
      private var m_tokenNeed:int;
      
      private var m_canClick:Boolean;
      
      private var m_timer:Timer;
      
      private var m_wine0:F_absGrid;
      
      private var m_wine1:F_absGrid;
      
      private var m_propData:PropBaseData;
      
      public function CatchSelect()
      {
         super();
         isExclusive = true;
         exclusiveType = EXCLUSIVE_FULLSCREEN;
         this.initBackGround();
      }
      
      public function openInit() : void
      {
         CatchDataModel.getInstance().reqUpdateCatchList();
         this.updateTokenNum(null);
         this.initListerner();
         this.m_soulSlotView.openInit();
         this.m_timer = new Timer(1000,1);
         this.m_canClick = true;
         this.m_timer.addEventListener(TimerEvent.TIMER_COMPLETE,this.onTimerOut);
      }
      
      public function refresh(param1:int) : void
      {
      }
      
      private function initListerner() : void
      {
         Global.g_Stage.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
         CatchControl.getInstance().addEventListener(SoulPalaceEvent.SoulSmallSlotChange,this.updateModule);
         this.m_closeBtn.addDisObjectEventListener(MouseEvent.CLICK,this.onCloseBtnClick);
         this.m_enter.addEventListener(MouseEvent.CLICK,this.onClickEnterBtn);
         this.m_buyToken.addEventListener(MouseEvent.CLICK,this.onClickBuyToken);
         this.m_huntSoul.addEventListener(MouseEvent.CLICK,this.onClickHuntBtn);
         CatchControl.getInstance().addEventListener(SoulPalaceEvent.SoulSmallSlotUpdate,this.updateEv);
         Global.g_LocalEvents.addEventListener(LocalEvent.UPDATE_TOKEN_NUM,this.updateTokenNum);
      }
      
      private function removeListerner() : void
      {
         Global.g_Stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
         CatchControl.getInstance().removeEventListener(SoulPalaceEvent.SoulSmallSlotChange,this.updateModule);
         this.m_closeBtn.addDisObjectEventListener(MouseEvent.CLICK,this.onCloseBtnClick);
         this.m_enter.removeEventListener(MouseEvent.CLICK,this.onClickEnterBtn);
         this.m_huntSoul.addEventListener(MouseEvent.CLICK,this.onClickHuntBtn);
         CatchControl.getInstance().addEventListener(SoulPalaceEvent.SoulSmallSlotUpdate,this.updateEv);
         Global.g_LocalEvents.removeEventListener(LocalEvent.UPDATE_TOKEN_NUM,this.updateTokenNum);
      }
      
      private function updateModule(param1:Event = null) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         m_soulSlotData = this.m_soulSlotView.getCurSlotData();
         if(!m_soulSlotData)
         {
            this.m_enter.enabled = false;
            this.m_otherSoul.visible = false;
            this.m_description1.text = "×0";
            this.m_name.text = "";
            this.m_mcTravelerHint.visible = false;
            this.m_resultBitmap.getBitmapDataByStr("");
            return;
         }
         this.m_enter.enabled = true;
         var _loc4_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(m_soulSlotData.itemId);
         if(!_loc4_)
         {
            return;
         }
         this.m_otherSoul.resetSoul(m_soulSlotData.itemId);
         this.m_name.text = _loc4_.name;
         this.m_mcTravelerHint.visible = _loc4_.iWalkerOpen == 1;
         this.m_tokenNeed = m_soulSlotData.token;
         this.m_description1.text = "×" + this.m_tokenNeed.toString();
         if(this.m_tokenNeed >= 100)
         {
            this.m_huntSoul.enabled = false;
         }
         else
         {
            this.m_huntSoul.enabled = true;
         }
         if(m_soulSlotData.evaluation > 0)
         {
            this.m_resultBitmap.getBitmapDataByStr(Result[m_soulSlotData.evaluation]);
         }
         else
         {
            this.m_resultBitmap.getBitmapDataByStr("");
         }
      }
      
      public function updateTokenNum(param1:Event) : void
      {
         this.m_tokenExist = GameData.me.token_num;
         if(this.m_tokenExist > 99)
         {
            this.m_tokenExist = 99;
         }
         this.m_description2.text = "×" + this.m_tokenExist.toString();
      }
      
      public function updateEv(param1:Event) : void
      {
         m_soulSlotData = this.m_soulSlotView.getCurSlotData();
         if(!m_soulSlotData)
         {
            return;
         }
         this.m_tokenExist = CatchDataModel.getInstance().getxjl();
         if(this.m_tokenExist > 99)
         {
            this.m_tokenExist = 99;
         }
         this.m_description2.text = "×" + this.m_tokenExist.toString();
         this.m_tokenNeed = m_soulSlotData.token;
         this.m_description1.text = "×" + this.m_tokenNeed.toString();
         if(m_soulSlotData.evaluation > 0)
         {
            this.m_resultBitmap.getBitmapDataByStr(Result[m_soulSlotData.evaluation]);
         }
         else
         {
            this.m_resultBitmap.getBitmapDataByStr("");
         }
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         this.m_hunterRes = new Bitmap();
         addElement(this.m_hunterRes);
      }
      
      override protected function measure() : void
      {
         super.measure();
         measuredHeight = constCFG.VIEW_HEIGHT;
         measuredWidth = constCFG.VIEW_WIDTH;
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
      }
      
      private function initBackGround() : void
      {
         this.m_backGround = Global.g_ResourcesManager.getResForDisObj("SJ_SoulPalace_SoulSelect") as MovieClip;
         addElement(this.m_backGround);
         this.m_closeBtn = new F_button(this.m_backGround["fla_btnClose"]);
         this.m_enter = new F_button(this.m_backGround["fla_btnBegin"]);
         this.m_buyToken = new F_button(this.m_backGround["fla_btnBuyToken"]);
         this.m_soulSlotView = new SoulSmallSlotView(this.m_backGround["fla_mcSoulView"]);
         this.m_huntSoul = new F_button(this.m_backGround["fla_btnHunterSoul"]);
         this.m_description1 = new F_label(this.m_backGround["fla_frmPanel"]["fla_text_xjl"]);
         this.m_description2 = new F_label(this.m_backGround["fla_frmPanel"]["fla_text_xjl2"]);
         this.m_name = new F_label(this.m_backGround["fla_frmPanel"]["fla_text_soulName"]);
         this.m_mcTravelerHint = this.m_backGround["fla_frmPanel"]["fla_mcTravelerHint"] as MovieClip;
         this.m_otherSoul = new F_soulFrame(this.m_backGround["fla_bmp_model"] as MovieClip,false);
         this.m_mcResultHolder = this.m_backGround["fla_frmPanel"]["fla_mcResultHolder"] as MovieClip;
         this.m_resultBitmap = new ResetBitmap();
         this.m_mcResultHolder.addChild(this.m_resultBitmap);
         var _loc1_:int = 1;
         this.m_backGround["fla_bmpWine0"]["fla_mcGridSelectEff"].visible = false;
         this.m_backGround["fla_bmpWine0"]["fla_mcGridSelectEff"] = null;
         this.m_backGround["fla_bmpWine0"]["fla_textOwn"].visible = false;
         this.m_backGround["fla_bmpWine1"]["fla_mcGridSelectEff"].visible = false;
         this.m_backGround["fla_bmpWine1"]["fla_mcGridSelectEff"] = null;
         this.m_backGround["fla_bmpWine1"]["fla_textOwn"].visible = false;
         this.m_wine0 = new F_absGrid(_loc1_,this.m_backGround["fla_bmpWine0"]);
         this.m_wine1 = new F_absGrid(_loc1_,this.m_backGround["fla_bmpWine1"]);
         this.m_propData = NewPropDataList.g_propList.getProp(6);
         this.m_wine0.addOrUpdateIcon(this.m_propData);
         this.m_wine1.addOrUpdateIcon(this.m_propData);
         this.createChildren();
      }
      
      private function onCloseBtnClick(param1:MouseEvent) : void
      {
         CatchControl.getInstance().closePanel();
      }
      
      private function onMouseOverHandler(param1:Event) : void
      {
      }
      
      private function onClickEnterBtn(param1:MouseEvent) : void
      {
         this.onEnterHandler();
      }
      
      private function onClickBuyToken(param1:MouseEvent) : void
      {
         Global.g_ShopControl.openBuyItemWindowByIndex(65);
      }
      
      private function onClickHuntBtn(param1:MouseEvent) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         if(GameData.me.slotID == 0)
         {
            _loc2_ = new PromptMsgCanCallBack("需要有武魂出战方能进入战魂。","提示",PromptWindowControl.PROMPT_TYPE_OK,null);
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         CatchControl.getInstance().closePanel();
         sj_soulPalace.getInstance().closePanel();
         if(m_soulSlotData)
         {
            HunterDataModel.getInstance().selectedSoulId = m_soulSlotData.itemId;
         }
         HunterDataModel.getInstance().selectedPalaceID = HunterDataModel.HUNTER_SOUL_NORMAL;
         ModuleManager.getInstance().openPanel(StaticModule.name_HunterSoul);
      }
      
      private function onEnterHandler() : void
      {
         if(this.m_canClick == false)
         {
            return;
         }
         this.m_canClick = false;
         this.m_timer.reset();
         this.m_timer.start();
         if(m_soulSlotData == null)
         {
            return;
         }
         if(this.m_tokenNeed >= 100)
         {
            StaticModule.promptControl.namespace1::autoDestroyText(this.m_name.text + "武魂已经绝版，无法从猎魂殿获得");
            return;
         }
         if(m_soulSlotData.evaluation <= 0)
         {
            CatchControl.getInstance().openWindowNoToken(0,this.m_name.text,m_soulSlotData.itemId);
            return;
         }
         if(this.m_tokenNeed > this.m_tokenExist)
         {
            CatchControl.getInstance().openWindowNoToken(1,this.m_name.text,m_soulSlotData.itemId);
            return;
         }
         SoulSmallSlotView.curItemId = m_soulSlotData.itemId;
         LearnSkillSend.sendTokenSubtract(m_soulSlotData.itemId);
      }
      
      private function onTimerOut(param1:Event = null) : void
      {
         this.m_canClick = true;
         this.m_timer.stop();
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         var _loc3_:PromptMsgKillSoul = null;
         if(staticCFG.guideStopKey == true)
         {
            return;
         }
         if(visible == false)
         {
            return;
         }
         if(isPopUp == false)
         {
            return;
         }
         var _loc2_:int = int(param1.keyCode);
         switch(_loc2_)
         {
            case GameSetMemoryData.s_attack_keyCode:
               this.onEnterHandler();
               return;
            default:
               return;
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.removeListerner();
      }
   }
}

namespace namespace1 = "ui.prompt:IPromptControl";
