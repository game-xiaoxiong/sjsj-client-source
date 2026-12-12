package soulCatch
{
   import Loading.LoadingConf;
   import cfg.Global;
   import control.MoneyControl;
   import control.load.ResetBitmap;
   import control.mall.MallDataControl;
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.gp.GPData;
   import data.soul.CatchData;
   import data.soul.SoulSlotXmlData;
   import event.GameEvent;
   import event.SoulPalaceEvent;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import render.role.PlayerFashion;
   import soulCatch.base.MovieCatchFailure;
   import soulCatch.base.MovieCatchSuccess;
   import soulCatch.base.PlayerBasicInfo;
   import soulCatch.base.PromptMsgBag;
   import soulCatch.base.WineIcon;
   import soulCatch.base.WineInfo;
   import ui.WindowNotClose;
   import ui.base.BitmapNumber;
   import uiComponent.button.F_button;
   import uiComponent.movieClip.F_soulFrame;
   import uiComponent.text.F_label;
   import uiComponent.text.F_playerName;
   import utils.ColorTool;
   import wx.component.Label;
   
   public class CatchPanel extends WindowNotClose
   {
      
      private var m_backGround:MovieClip;
      
      private var m_buyGroup:MovieClip;
      
      private var m_closeBtn:F_button;
      
      private var m_myExp:BitmapNumber;
      
      private var m_gold:F_label;
      
      private var m_coin:F_label;
      
      private var m_talk:F_label;
      
      private var m_name:F_label;
      
      private var m_txtCount:F_label;
      
      private var m_playerName:F_playerName;
      
      private var m_movieTalk:MovieClip;
      
      private var m_player_info:PlayerBasicInfo;
      
      private var m_otherSoul:F_soulFrame;
      
      private var m_normalGrid:Array;
      
      private var m_normalInfo:Array;
      
      private var m_description1:Label;
      
      private var m_talkStr:Array;
      
      private var m_timerPlay:Timer;
      
      private var m_timerDelay:Timer;
      
      private var m_movieFailure:MovieCatchFailure;
      
      private var m_movieSuccess:MovieCatchSuccess;
      
      private var m_player:PlayerFashion;
      
      private var GRID_NUM:int = 4;
      
      private var m_mcGPIconHolder:MovieClip;
      
      private var m_GPIconBitmap:ResetBitmap;
      
      private var m_txtCountY:int;
      
      public function CatchPanel()
      {
         super();
         isExclusive = true;
         exclusiveType = EXCLUSIVE_FULLSCREEN;
         this.m_timerDelay = new Timer(1000,4.7);
         this.m_timerDelay.addEventListener(TimerEvent.TIMER_COMPLETE,this.onTimerDelayOut);
         this.m_timerPlay = new Timer(1000,8.7);
         this.m_timerPlay.addEventListener(TimerEvent.TIMER_COMPLETE,this.onTimerPlayContinue);
      }
      
      public function openInit() : void
      {
         if(!this.m_backGround)
         {
            this.initUI();
         }
         var _loc1_:CatchData = CatchSelect.m_soulSlotData;
         if(!_loc1_)
         {
            return;
         }
         var _loc2_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(_loc1_.itemId);
         if(!_loc2_)
         {
            return;
         }
         this.m_otherSoul.resetSoul(_loc1_.itemId);
         this.m_name.text = _loc2_.name;
         this.m_playerName.update(GameData.me);
         this.initNormalGrid();
         this.m_description1.text = "结果： 未开始";
         this.updataVip();
         CatchControl.getInstance().addEventListener(SoulPalaceEvent.CatchResult,this.showResult);
         CatchControl.getInstance().addEventListener(SoulPalaceEvent.BuyWineResult,this.buyWineResult);
         CatchControl.getInstance().addEventListener(SoulPalaceEvent.TalkInterrupt,this.onTimerPlayOut);
         CatchControl.getInstance().addEventListener(SoulPalaceEvent.UpdateRate,this.updateRates);
         this.updateRate();
      }
      
      private function initUI() : void
      {
         this.m_backGround = Global.g_ResourcesManager.getResForDisObj("SJ_SoulPalace_SoulPanel") as MovieClip;
         addElement(this.m_backGround);
         this.m_otherSoul = new F_soulFrame(this.m_backGround["fla_frmPanel"]["fla_bmpModel"],false);
         this.m_closeBtn = new F_button(this.m_backGround["fla_btnClose"]);
         this.m_closeBtn.addDisObjectEventListener(MouseEvent.CLICK,this.onCloseBtnClick);
         this.m_player = new PlayerFashion();
         this.m_player.renderBackground(false);
         this.m_backGround["fla_frmPanel"]["fla_mcPlayerHolder"].addChild(this.m_player);
         this.m_player.reset(GameData.me);
         this.m_coin = new F_label(this.m_backGround["fla_frmPanel"]["fla_textCoin"]);
         this.m_gold = new F_label(this.m_backGround["fla_frmPanel"]["fla_textGold"]);
         this.updateGold();
         this.m_talk = new F_label(this.m_backGround["fla_frmPanel"]["fla_mcMovieTalk"]["fla_mcTalk"]["fla_textTalk"]);
         this.m_name = new F_label(this.m_backGround["fla_frmPanel"]["fla_textName"]);
         this.m_playerName = new F_playerName(this.m_backGround["fla_frmPanel"]["fla_textPlayerName"]);
         this.m_playerName.showFrame = true;
         this.m_movieTalk = this.m_backGround["fla_frmPanel"]["fla_mcMovieTalk"];
         this.m_movieTalk.visible = !LoadingConf.g_isMobile;
         this.m_movieFailure = new MovieCatchFailure(this.m_backGround["fla_mcFailure"]);
         this.m_movieSuccess = new MovieCatchSuccess(this.m_backGround["fla_mcSuccess"]);
         this.m_buyGroup = this.m_backGround["fla_mcBuyPanel"];
         this.m_mcGPIconHolder = this.m_backGround["fla_frmPanel"]["fla_mcGPIconHolder"] as MovieClip;
         this.m_movieFailure.hide();
         this.m_movieSuccess.hide();
         this.m_txtCount = new F_label(this.m_buyGroup["fla_txtCountTips"]);
         this.m_txtCount.visible = false;
         this.m_txtCountY = this.m_txtCount.y;
         this.m_movieFailure.addEventListener(Event.COMPLETE,this.onFailureMovieCompleted);
         this.m_movieSuccess.addEventListener(Event.COMPLETE,this.onSuccessMovieCompleted);
         this.m_description1 = new Label();
         this.m_description1.text = "结果： 未开始";
         this.m_description1.fontColor = 65535;
         this.m_description1.move(700,5);
      }
      
      private function updateGold() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _loc1_ = int(MoneyControl.getInstance().gold);
         _loc2_ = int(MoneyControl.getInstance().sycee);
         _loc2_ += MoneyControl.getInstance().store;
         this.m_coin.text = _loc2_.toString();
         this.m_gold.text = _loc1_.toString();
      }
      
      private function buyWineResult(param1:Event) : void
      {
         this.updateEvents();
      }
      
      private function updateRates(param1:Event) : void
      {
         this.updateRate();
      }
      
      private function showResult(param1:Event) : void
      {
         var _loc3_:PromptMsgBag = null;
         var _loc2_:int = CatchDataModel.getInstance().getres();
         if(_loc2_ == 0)
         {
            this.m_movieSuccess.play();
            this.m_movieSuccess.update();
            this.m_description1.text = "结果：成功";
            this.onMoviePlay();
         }
         else if(_loc2_ == 1)
         {
            this.m_description1.text = "结果：背包满";
            _loc3_ = new PromptMsgBag();
            PromptWindowControl.getInstance().prompt(_loc3_);
         }
         else if(_loc2_ == 2)
         {
            this.m_description1.text = "结果：不够酒";
         }
         else if(_loc2_ == 3)
         {
            this.m_movieFailure.play();
            this.m_movieFailure.update();
            this.m_description1.text = "结果：失败";
            this.onMoviePlay();
            this.m_timerDelay.reset();
            this.m_timerDelay.start();
         }
         this.updateNum();
         this.updateEvents();
         this.updateGold();
         this.updateRate();
      }
      
      private function showBuyWineResult() : void
      {
      }
      
      private function initNormalGrid() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:WineIcon = null;
         var _loc5_:WineInfo = null;
         var _loc9_:Array = null;
         var _loc10_:Array = null;
         var _loc11_:Array = null;
         var _loc12_:Array = null;
         var _loc13_:Array = null;
         var _loc14_:Array = null;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc19_:String = null;
         var _loc21_:String = null;
         var _loc22_:MovieClip = null;
         var _loc23_:MovieClip = null;
         var _loc1_:CatchData = CatchSelect.m_soulSlotData;
         if(!_loc1_)
         {
            return;
         }
         var _loc6_:String = _loc1_.probability;
         var _loc7_:Array = _loc6_.split(";");
         var _loc8_:String = _loc1_.Dialogue;
         this.m_talkStr = _loc8_.split(";");
         _loc10_ = new Array();
         _loc11_ = new Array();
         _loc12_ = new Array();
         _loc13_ = new Array();
         _loc14_ = new Array();
         this.m_talk.text = this.m_talkStr[2];
         this.m_movieTalk.play();
         this.m_timerPlay.reset();
         this.m_timerPlay.start();
         _loc2_ = 0;
         while(_loc2_ < 25)
         {
            if(_loc7_[_loc2_] != null)
            {
               _loc9_ = (_loc7_[_loc2_] as String).split(",");
               if(_loc2_ % 5 == 0)
               {
                  _loc10_.push(int(_loc9_[0]));
                  _loc11_.push(int(_loc9_[1]));
                  _loc12_.push(int(_loc9_[2]));
               }
               else
               {
                  _loc13_.push(int(_loc9_[0]));
                  _loc14_.push(int(_loc9_[1]));
               }
            }
            _loc2_++;
         }
         var _loc15_:Array = MallDataControl.getInstance().getAllProp();
         var _loc18_:String = "fla_bmpWine";
         var _loc20_:String = "fla_mcBuy";
         this.clearNormalGrid();
         this.clearNormalInfo();
         this.GRID_NUM = _loc10_.length;
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            _loc19_ = _loc18_ + _loc3_;
            _loc21_ = _loc20_ + _loc3_;
            _loc22_ = this.m_backGround["fla_mcBuyPanel"][_loc19_];
            _loc23_ = this.m_backGround["fla_mcBuyPanel"][_loc21_];
            if(_loc10_[_loc3_] == 0 || _loc10_[_loc3_] == null)
            {
               _loc22_.visible = false;
               _loc23_.visible = false;
            }
            else
            {
               _loc22_.visible = true;
               _loc23_.visible = true;
               _loc2_ = 0;
               while(_loc2_ < _loc15_.length)
               {
                  if(_loc15_[_loc2_].prop.itemId == _loc10_[_loc3_])
                  {
                     _loc16_ = int(_loc15_[_loc2_].price);
                     _loc17_ = int(_loc15_[_loc2_].sellState);
                     break;
                  }
                  _loc2_++;
               }
               _loc19_ = _loc18_ + _loc3_;
               _loc21_ = _loc20_ + _loc3_;
               _loc4_ = new WineIcon(this.m_backGround["fla_mcBuyPanel"][_loc19_],_loc1_.itemId,_loc10_[_loc3_],_loc11_[_loc3_],_loc16_,_loc17_);
               _loc5_ = new WineInfo(this.m_backGround["fla_mcBuyPanel"][_loc21_],_loc1_.itemId,_loc10_[_loc3_],_loc11_[_loc3_],_loc16_,_loc17_);
               _loc4_.visible = true;
               this.m_normalGrid.push(_loc4_);
               this.m_normalInfo.push(_loc5_);
            }
            _loc3_++;
         }
      }
      
      private function clearNormalGrid() : void
      {
         var _loc1_:WineIcon = null;
         for each(_loc1_ in this.m_normalGrid)
         {
            _loc1_.clear();
         }
         this.m_normalGrid = [];
      }
      
      private function clearNormalInfo() : void
      {
         var _loc1_:WineInfo = null;
         for each(_loc1_ in this.m_normalInfo)
         {
            _loc1_.clear();
         }
         this.m_normalInfo = [];
      }
      
      public function updateNum() : void
      {
         var _loc1_:int = 0;
         var _loc2_:WineIcon = null;
         _loc1_ = 0;
         while(_loc1_ < this.GRID_NUM)
         {
            _loc2_ = this.m_normalGrid[_loc1_];
            _loc2_.setnum();
            _loc1_++;
         }
      }
      
      public function updateEvents() : void
      {
         var _loc1_:int = 0;
         var _loc2_:WineIcon = null;
         var _loc3_:WineInfo = null;
         _loc1_ = 0;
         while(_loc1_ < this.GRID_NUM)
         {
            _loc2_ = this.m_normalGrid[_loc1_];
            _loc2_.setEvent();
            _loc3_ = this.m_normalInfo[_loc1_];
            _loc3_.setEvent();
            _loc1_++;
         }
      }
      
      public function updateRate() : void
      {
         var _loc1_:int = 0;
         var _loc2_:WineInfo = null;
         var _loc3_:int = CatchDataModel.getInstance().getcrate();
         _loc1_ = 0;
         while(_loc1_ < this.GRID_NUM)
         {
            _loc2_ = this.m_normalInfo[_loc1_];
            _loc2_.setRate(_loc3_);
            _loc1_++;
         }
         var _loc4_:int = CatchDataModel.getInstance().leftCount;
         var _loc5_:int = CatchDataModel.getInstance().jindingLeftCount;
         var _loc6_:CatchData = CatchSelect.m_soulSlotData;
         if(_loc4_ > 0 && _loc6_.soulStage == 4)
         {
            this.m_txtCount.visible = true;
            this.m_txtCount.text = "剩余" + _loc4_ + "次必成功猎取优+武魂";
            this.m_txtCount.y = this.m_txtCountY;
         }
         else
         {
            this.m_txtCount.visible = true;
            this.m_txtCount.y = this.m_txtCountY + (this.GRID_NUM - 1) * 55;
            this.m_txtCount.text = "金鼎酒猎魂" + _loc5_ + "次必得优+";
         }
      }
      
      public function removeEvents() : void
      {
         var _loc1_:int = 0;
         var _loc2_:WineIcon = null;
         var _loc3_:WineInfo = null;
         _loc1_ = 0;
         while(_loc1_ < this.GRID_NUM)
         {
            _loc2_ = this.m_normalGrid[_loc1_];
            _loc2_.removeEvent();
            _loc3_ = this.m_normalInfo[_loc1_];
            _loc3_.removeEvent();
            _loc1_++;
         }
      }
      
      private function onCloseBtnClick(param1:MouseEvent) : void
      {
         this.clearNormalGrid();
         CatchControl.getInstance().closeCatchPanel();
         CatchControl.getInstance().openPanel();
      }
      
      private function onFailureMovieCompleted(param1:Event) : void
      {
         this.m_buyGroup.visible = true;
         this.m_otherSoul.visible = true;
         this.m_closeBtn.enabled = true;
         Global.g_LocalEvents.dispatchEvent(new GameEvent(GameEvent.NEW_GUIDE_CATCH_SOUL_ANIMATION_COMPLETE));
      }
      
      private function onSuccessMovieCompleted(param1:Event) : void
      {
         this.m_buyGroup.visible = true;
         this.m_otherSoul.visible = true;
         this.m_closeBtn.enabled = true;
         this.onCloseBtnClick(null);
         CatchControl.getInstance().openPanel();
         Global.g_LocalEvents.dispatchEvent(new GameEvent(GameEvent.NEW_GUIDE_CATCH_SOUL_ANIMATION_COMPLETE));
      }
      
      private function onMoviePlay() : void
      {
         this.m_buyGroup.visible = false;
         this.m_otherSoul.visible = false;
         this.m_closeBtn.enabled = false;
      }
      
      private function onTimerPlayOut(param1:Event = null) : void
      {
         this.m_timerPlay.stop();
      }
      
      private function onTimerDelayOut(param1:Event = null) : void
      {
         this.m_talk.text = this.m_talkStr[1];
         this.m_timerDelay.stop();
         this.m_movieTalk.play();
         this.m_timerPlay.reset();
         this.m_timerPlay.start();
      }
      
      private function onTimerPlayContinue(param1:Event = null) : void
      {
         this.m_talk.text = this.m_talkStr[2];
         this.m_timerPlay.reset();
         this.m_timerPlay.start();
         this.m_movieTalk.play();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.m_movieFailure.hide();
         this.m_movieSuccess.hide();
         this.m_buyGroup.visible = true;
         this.m_otherSoul.visible = true;
         this.m_closeBtn.enabled = true;
         CatchControl.getInstance().removeEventListener(SoulPalaceEvent.CatchResult,this.showResult);
      }
      
      public function updataVip() : void
      {
         this.m_GPIconBitmap = new ResetBitmap();
         this.m_mcGPIconHolder.addChild(this.m_GPIconBitmap);
         this.m_GPIconBitmap.getBitmapDataByStr(GPData.getInstance().getGPIcon(GameData.me.vipLevel));
         if(!GameData.me.IAmGP)
         {
            this.m_GPIconBitmap.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            this.m_GPIconBitmap.filters = null;
         }
      }
   }
}

