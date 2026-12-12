package ui.conquer
{
   import Loading.LoadingConf;
   import cfg.Global;
   import control.KeyControl;
   import control.conquer.ConquerControl;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import control.sceneAnimation.SceneAnimationControl;
   import data.GameData;
   import data.SoulAvatarData;
   import data.conquer.ConquerData;
   import data.conquer.OneConquerPass;
   import data.passData.PassData;
   import event.LocalEvent;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class ConquerPanel extends UIComponent
   {
      
      private static const START_X:int = 150;
      
      private static const START_Y:int = 85;
      
      private static const X_OFFSET:int = 79;
      
      private static const Y_OFFSET:int = 42;
      
      private var m_soulArr:Array;
      
      private var m_animationItemArr:Array;
      
      private var m_content:MovieClip;
      
      private var m_btnBack:F_button;
      
      private var m_mcTitle:MovieClip;
      
      private var m_mcTitleHolder:MovieClip;
      
      private var m_mcShow:MovieClip;
      
      private var m_textSoulName:TextField;
      
      private var m_mcSoulHalfBody:MovieClip;
      
      private var m_mcSoulHolder:MovieClip;
      
      private var m_mcSoulWordAnimation:MovieClip;
      
      private var m_btnStart:F_button;
      
      private var m_mcSoulWord:MovieClip;
      
      private var m_txtSoulWordText:F_label;
      
      private var m_titleArr:Array;
      
      private var m_titleBitmap:Bitmap;
      
      private var m_currentLevel:int;
      
      private var m_itemAnimationLevel:int;
      
      private var m_itemAnimationPreCount:int;
      
      private var m_itemAnimationRow:int;
      
      private var m_selectedSoul:int;
      
      private var m_mcSoulHead:MovieClip;
      
      private var m_killingAnimation:MovieClip;
      
      private var m_mySoulHeadBitmap:ResetBitmap;
      
      private var m_tobeSelectSoul:Array;
      
      private var m_halfBodyBitmap:ResetBitmap;
      
      private var m_bpWeak:BitmapData;
      
      private var m_txtDes:F_label;
      
      public function ConquerPanel()
      {
         super();
         init();
      }
      
      private function init() : void
      {
         var _loc2_:ConquerAnimationItem = null;
         var _loc3_:OneConquerPass = null;
         var _loc5_:int = 0;
         m_content = Global.g_ResourcesManager.getResForDisObj("FlaConquerBackGround") as MovieClip;
         m_btnBack = new F_button(m_content["fla_btnBack"] as SimpleButton);
         m_mcTitle = m_content["fla_mcTitle"] as MovieClip;
         m_mcTitleHolder = m_content["fla_mcTitle"]["fla_mcTitleHolder"] as MovieClip;
         m_mcShow = m_content["fla_mcShow"] as MovieClip;
         m_textSoulName = m_content["fla_textSoulName"] as TextField;
         m_mcSoulHalfBody = m_content["fla_mcSoulHalfBody"] as MovieClip;
         m_mcSoulHolder = m_content["fla_mcSoulHalfBody"]["fla_mcSoulHolder"] as MovieClip;
         m_btnStart = new F_button(m_content["fla_btnStart"] as SimpleButton);
         m_mcSoulWordAnimation = m_content["fla_mcSoulWordAnimation"] as MovieClip;
         m_mcSoulWord = m_content["fla_mcSoulWordAnimation"]["fla_mcSoulWord"] as MovieClip;
         m_txtSoulWordText = new F_label(m_content["fla_mcSoulWordAnimation"]["fla_mcSoulWord"]["fla_txtSoulWordText"] as TextField);
         m_titleArr = [Global.g_ResourcesManager.getResForBitmap("FlaConqueFirstBattle_Png"),Global.g_ResourcesManager.getResForBitmap("FlaConqueSecondBattle_Png"),Global.g_ResourcesManager.getResForBitmap("FlaConqueThirdBattle_Png"),Global.g_ResourcesManager.getResForBitmap("FlaConqueFourthBattle_Png"),Global.g_ResourcesManager.getResForBitmap("FlaConqueFifthBattle_Png")];
         m_bpWeak = Global.g_ResourcesManager.getResForBitmap("Fla_WeakBackground_Png");
         m_txtDes = new F_label(m_content["fla_txtWeakDes"] as TextField);
         m_txtDes.text = "";
         m_killingAnimation = Global.g_ResourcesManager.getResForDisObj("FlaConquerKillingAnimation") as MovieClip;
         m_mcSoulHead = m_killingAnimation["fla_mcSoulHead"] as MovieClip;
         this.changeTitle(1);
         var _loc4_:int = 0;
         this.m_animationItemArr = [];
         var _loc6_:int = 1;
         var _loc1_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < 15)
         {
            if(++_loc1_ > _loc6_)
            {
               _loc6_++;
               _loc1_ = 1;
            }
            _loc2_ = new ConquerAnimationItem();
            _loc2_.x = (_loc6_ - 1) * 79 + 150;
            _loc2_.y = (_loc1_ * 2 - 2 + 5 - _loc6_) * 42 + 85;
            _loc3_ = ConquerControl.getInstance().config.getOneConquerPassBYidAndType(_loc5_ + 1,ConquerControl.m_type);
            _loc2_.setSoulHead(_loc3_.bossImage);
            _loc2_.state = _loc4_;
            this.m_animationItemArr[_loc5_] = _loc2_;
            this.m_content.addChild(_loc2_);
            _loc5_++;
         }
         this.addChild(this.m_content);
         this.addChild(this.m_killingAnimation);
         this.m_killingAnimation.visible = false;
         m_halfBodyBitmap = new ResetBitmap();
         this.m_mcSoulHolder.addChild(m_halfBodyBitmap);
         this.closeByEsc = false;
      }
      
      protected function onTransformType(param1:MouseEvent) : void
      {
         ConquerControl.getInstance().openPanel(false,true,2);
      }
      
      public function changeTitle(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc7_:String = null;
         var _loc5_:int = 0;
         if(param1 < 1 || param1 > 5)
         {
            throw new Error("过关斩将关数错误");
         }
         if(param1 == 1)
         {
            m_txtDes.visible = true;
         }
         else
         {
            m_txtDes.visible = false;
         }
         if(this.m_titleBitmap)
         {
            if(this.m_titleBitmap.parent)
            {
               this.m_titleBitmap.parent.removeChild(this.m_titleBitmap);
            }
         }
         if(ConquerControl.m_type == 2)
         {
            _loc2_ = 910001;
            _loc7_ = "精英模式";
            m_titleBitmap = new Bitmap(m_titleArr[param1 - 1] as BitmapData);
         }
         else if(ConquerControl.m_type == 3)
         {
            _loc2_ = 920001;
            _loc7_ = "挑战次数";
            m_titleBitmap = new Bitmap(m_bpWeak);
            m_titleBitmap.y = 14;
         }
         else
         {
            _loc2_ = 900001;
            _loc7_ = "普通模式";
            m_titleBitmap = new Bitmap(m_titleArr[param1 - 1] as BitmapData);
         }
         var _loc8_:int = int(GameData.g_comPassList.getPassComCount(_loc2_));
         var _loc6_:PassData = GameData.g_passKeyBox.getValue(_loc2_);
         var _loc3_:Boolean = GameData.me.vipStatus == 1 || GameData.me.vipStatus == 3;
         var _loc4_:String = "";
         if(_loc3_ && (_loc2_ == 910001 || _loc2_ == 920001))
         {
            _loc5_ = _loc6_.cycleCount + 1 - _loc8_;
            _loc4_ = _loc7_ + (_loc5_ - 1 > 0 ? _loc5_ - 1 : 0) + "/" + _loc6_.cycleCount + "    GP额外：" + (_loc5_ > 1 ? 1 : _loc5_) + "/1";
         }
         else
         {
            _loc5_ = _loc6_.cycleCount - _loc8_;
            _loc4_ = _loc7_ + _loc5_ + "/" + _loc6_.cycleCount + (_loc2_ == 910001 ? "    GP额外：0/0" : "");
         }
         m_txtDes.text = _loc4_;
         m_mcTitleHolder.addChild(m_titleBitmap);
      }
      
      public function resetData(param1:ConquerData) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         this.m_currentLevel = param1.conquerLevel;
         this.changeTitle(param1.conquerLevel);
         _loc6_ = 0;
         while(_loc6_ < param1.conquerLevel)
         {
            _loc2_ = _loc6_ + 1;
            _loc5_ = 0;
            while(_loc5_ <= _loc6_)
            {
               (this.m_animationItemArr[_loc4_ + _loc5_] as ConquerAnimationItem).state = 0;
               _loc5_++;
            }
            if(_loc2_ == param1.conquerLevel)
            {
               if(_loc2_ == 1)
               {
                  (this.m_animationItemArr[0] as ConquerAnimationItem).state = 1;
                  m_tobeSelectSoul = [0];
               }
               else
               {
                  m_tobeSelectSoul = [_loc4_ + _loc3_,_loc4_ + _loc3_ + 1];
                  (this.m_animationItemArr[m_tobeSelectSoul[0]] as ConquerAnimationItem).state = 1;
                  (this.m_animationItemArr[m_tobeSelectSoul[1]] as ConquerAnimationItem).state = 1;
               }
            }
            else
            {
               if(_loc2_ != 1)
               {
                  (this.m_animationItemArr[_loc4_ + _loc3_] as ConquerAnimationItem).state = 2;
                  (this.m_animationItemArr[_loc4_ + _loc3_ + 1] as ConquerAnimationItem).state = 2;
               }
               _loc3_ = param1.chosedPass[_loc6_] - _loc4_;
               _loc4_ += _loc2_;
               (this.m_animationItemArr[param1.chosedPass[_loc6_]] as ConquerAnimationItem).state = 3;
            }
            _loc6_++;
         }
      }
      
      public function playKillingAnimationAndOpen() : void
      {
         if(SceneAnimationControl.getInstance().state == 2)
         {
            this.onKillingAnimationStop(null);
            Global.g_LocalEvents.removeEventListener("SLOW_DOWN_ANIMATION_OVER",onKillingAnimationStopClose);
         }
         else
         {
            Global.g_LocalEvents.addEventListener("SLOW_DOWN_ANIMATION_OVER",onKillingAnimationStop);
            Global.g_LocalEvents.removeEventListener("SLOW_DOWN_ANIMATION_OVER",onKillingAnimationStopClose);
         }
         this.m_content.visible = false;
         this.m_killingAnimation.visible = false;
         this.m_content.visible = false;
      }
      
      private function onKillingAnimationStop(param1:LocalEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("SLOW_DOWN_ANIMATION_OVER",onKillingAnimationStop);
         this.startAnimation();
      }
      
      public function playKillingAnimationAndClose() : void
      {
         if(SceneAnimationControl.getInstance().state == 2)
         {
            this.onKillingAnimationStopClose(null);
            Global.g_LocalEvents.removeEventListener("SLOW_DOWN_ANIMATION_OVER",onKillingAnimationStopClose);
         }
         else
         {
            Global.g_LocalEvents.addEventListener("SLOW_DOWN_ANIMATION_OVER",onKillingAnimationStopClose);
         }
         this.m_killingAnimation.visible = false;
         this.m_content.visible = false;
      }
      
      private function onKillingAnimationStopClose(param1:LocalEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("CONQUER_KILLING_ANIMATION_END"));
         Global.g_LocalEvents.addEventListener("SLOW_DOWN_ANIMATION_OVER",onKillingAnimationStopClose);
         Global.g_LocalEvents.removeEventListener("SLOW_DOWN_ANIMATION_OVER",onKillingAnimationStopClose);
         this.hide();
      }
      
      public function startAnimation() : void
      {
         var _loc1_:ConquerAnimationItem = null;
         this.m_content.visible = true;
         this.m_btnBack.visible = false;
         this.m_btnStart.visible = false;
         this.m_mcSoulHalfBody.visible = false;
         this.m_mcSoulWordAnimation.visible = false;
         this.m_textSoulName.visible = false;
         this.m_mcShow.visible = false;
         for each(_loc1_ in this.m_animationItemArr)
         {
            _loc1_.visible = false;
         }
         this.startTitleAnimation();
      }
      
      private function startTitleAnimation() : void
      {
         this.m_mcTitle.visible = true;
         this.m_mcTitle.gotoAndPlay(1);
         if(LoadingConf.g_isMobile)
         {
            this.addEventListener("enterFrame",handler);
         }
         else
         {
            this.m_mcTitle.addEventListener("STOP",onTitleAnimationComplete);
         }
      }
      
      private function handler(param1:Event) : void
      {
         if(this.m_mcTitle.currentFrame == this.m_mcTitle.totalFrames)
         {
            this.removeEventListener("enterFrame",handler);
            this.m_mcTitle.stop();
            onTitleAnimationComplete(null);
         }
      }
      
      private function onTitleAnimationComplete(param1:Event) : void
      {
         this.startShowItemAnimation();
      }
      
      private function startShowItemAnimation() : void
      {
         this.m_itemAnimationLevel = 1;
         this.m_itemAnimationPreCount = 0;
         this.showFirstAnimation();
      }
      
      private function showFirstAnimation() : void
      {
         var _loc1_:ConquerAnimationItem = this.m_animationItemArr[this.m_itemAnimationPreCount] as ConquerAnimationItem;
         _loc1_.visible = true;
         _loc1_.playAnimation(0);
         _loc1_.addEventListener("ANIMATION_END",onShowFirstAnimationEnd);
      }
      
      private function onShowFirstAnimationEnd(param1:Event) : void
      {
         (param1.target as ConquerAnimationItem).removeEventListener("ANIMATION_END",onShowFirstAnimationEnd);
         if(this.m_itemAnimationLevel < 5)
         {
            this.m_itemAnimationPreCount += this.m_itemAnimationLevel;
            this.m_itemAnimationLevel++;
            showFirstAnimation();
         }
         else
         {
            this.m_itemAnimationRow = 1;
            showSecondAnimation();
         }
      }
      
      private function showSecondAnimation() : void
      {
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:ConquerAnimationItem = null;
         var _loc2_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            _loc2_ += _loc1_;
            if(_loc1_ >= this.m_itemAnimationRow)
            {
               _loc3_ = _loc2_ + this.m_itemAnimationRow;
               _loc4_ = this.m_animationItemArr[_loc3_] as ConquerAnimationItem;
               _loc4_.playAnimation(1);
               _loc4_.visible = true;
               if(_loc1_ == this.m_itemAnimationRow)
               {
                  _loc4_.addEventListener("ANIMATION_END",onShowSecondAnimationEnd);
               }
            }
            _loc1_++;
         }
      }
      
      private function onShowSecondAnimationEnd(param1:Event) : void
      {
         (param1.target as ConquerAnimationItem).removeEventListener("ANIMATION_END",onShowSecondAnimationEnd);
         if(this.m_itemAnimationRow < 4)
         {
            this.m_itemAnimationRow++;
            showSecondAnimation();
         }
         else
         {
            m_itemAnimationLevel = 1;
            showInverseAnimation();
         }
      }
      
      private function showInverseAnimation() : void
      {
         var _loc1_:int = 0;
         var _loc4_:ConquerAnimationItem = null;
         var _loc3_:int = 0;
         var _loc2_:Boolean = false;
         _loc1_ = 1;
         while(_loc1_ < this.m_itemAnimationLevel)
         {
            _loc3_ += _loc1_;
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < this.m_itemAnimationLevel)
         {
            _loc4_ = this.m_animationItemArr[_loc3_ + _loc1_] as ConquerAnimationItem;
            if(_loc4_.state != 0)
            {
               _loc4_.playAnimation(3);
               if(!_loc2_)
               {
                  _loc4_.addEventListener("ANIMATION_END",onShowInverseAnimationEnd);
                  _loc2_ = true;
               }
            }
            _loc1_++;
         }
      }
      
      private function onShowInverseAnimationEnd(param1:Event) : void
      {
         (param1.target as ConquerAnimationItem).removeEventListener("ANIMATION_END",onShowInverseAnimationEnd);
         if(this.m_itemAnimationLevel != this.m_currentLevel)
         {
            this.m_itemAnimationLevel++;
            this.showInverseAnimation();
         }
         else
         {
            showAll();
         }
      }
      
      private function showAll() : void
      {
         this.m_btnBack.visible = true;
         this.m_btnStart.visible = true;
         this.m_mcSoulHalfBody.visible = true;
         this.playSoulHalfBody();
         this.m_textSoulName.visible = true;
         this.m_mcShow.visible = true;
         (this.m_animationItemArr[this.m_tobeSelectSoul[0]] as ConquerAnimationItem).playAnimation(5);
         this.m_selectedSoul = this.m_tobeSelectSoul[0];
         this.changeHalfBodyData();
         updateAllSmallHead();
         initEventListener();
      }
      
      private function initEventListener() : void
      {
         this.m_btnBack.addDisObjectEventListener("click",onBackClick);
         this.m_btnStart.addDisObjectEventListener("click",onStartClick);
         if(LoadingConf.g_isMobile)
         {
            (this.m_animationItemArr[this.m_tobeSelectSoul[0]] as ConquerAnimationItem).btnClick.addEventListener("click",onBtnClickSoul);
         }
         else
         {
            (this.m_animationItemArr[this.m_tobeSelectSoul[0]] as ConquerAnimationItem).addEventListener("click",onClickSoul);
            (this.m_animationItemArr[this.m_tobeSelectSoul[0]] as ConquerAnimationItem).mouseChildren = false;
         }
         (this.m_animationItemArr[this.m_tobeSelectSoul[0]] as ConquerAnimationItem).buttonMode = true;
         if(this.m_tobeSelectSoul[1] != null)
         {
            if(LoadingConf.g_isMobile)
            {
               (this.m_animationItemArr[this.m_tobeSelectSoul[1]] as ConquerAnimationItem).btnClick.addEventListener("click",onBtnClickSoul);
            }
            else
            {
               (this.m_animationItemArr[this.m_tobeSelectSoul[1]] as ConquerAnimationItem).addEventListener("click",onClickSoul);
               (this.m_animationItemArr[this.m_tobeSelectSoul[1]] as ConquerAnimationItem).mouseChildren = false;
            }
            (this.m_animationItemArr[this.m_tobeSelectSoul[1]] as ConquerAnimationItem).buttonMode = true;
         }
         Global.g_Stage.addEventListener("keyDown",onKeyDown);
      }
      
      private function onBackClick(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("CONQUER_RETURN"));
      }
      
      private function onStartClick(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("CONQUER_START_GAME",[this.m_selectedSoul + 1]));
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         switch(param1.keyCode)
         {
            case KeyControl.gAttack_Code:
               this.onStartClick(null);
               break;
            case 74:
               this.onStartClick(null);
               break;
            case 38:
            case KeyControl.gMoveUpCode:
               if(this.m_tobeSelectSoul[1] != null && this.m_selectedSoul == this.m_tobeSelectSoul[1])
               {
                  this.changeSelectedSoul(this.m_tobeSelectSoul[0]);
               }
               break;
            case 40:
            case KeyControl.gMoveDownCode:
               if(this.m_tobeSelectSoul[1] != null && this.m_selectedSoul == this.m_tobeSelectSoul[0])
               {
                  this.changeSelectedSoul(this.m_tobeSelectSoul[1]);
               }
         }
      }
      
      private function onBtnClickSoul(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.target as SimpleButton;
         this.clickHandler(_loc2_.parent.parent.parent);
      }
      
      private function clickHandler(param1:Object) : void
      {
         if(param1 == this.m_animationItemArr[this.m_tobeSelectSoul[0]])
         {
            if(this.m_selectedSoul != this.m_tobeSelectSoul[0])
            {
               this.changeSelectedSoul(this.m_tobeSelectSoul[0]);
            }
            else
            {
               this.onStartClick(null);
            }
         }
         else if(this.m_tobeSelectSoul[1] != null)
         {
            if(this.m_selectedSoul != this.m_tobeSelectSoul[1])
            {
               this.changeSelectedSoul(this.m_tobeSelectSoul[1]);
            }
            else
            {
               this.onStartClick(null);
            }
         }
      }
      
      private function onClickSoul(param1:MouseEvent) : void
      {
         clickHandler(param1.target);
      }
      
      private function changeSelectedSoul(param1:int) : void
      {
         (this.m_animationItemArr[this.m_selectedSoul] as ConquerAnimationItem).playAnimation(4);
         this.m_selectedSoul = param1;
         (this.m_animationItemArr[this.m_selectedSoul] as ConquerAnimationItem).playAnimation(5);
         this.changeSoul();
      }
      
      private function removeAllListener() : void
      {
         this.m_btnBack.removeDisObjectEventListener("click",onBackClick);
         this.m_btnStart.removeDisObjectEventListener("click",onStartClick);
         Global.g_Stage.removeEventListener("keyDown",onKeyDown);
         if(LoadingConf.g_isMobile)
         {
            (this.m_animationItemArr[this.m_tobeSelectSoul[0]] as ConquerAnimationItem).btnClick.removeEventListener("click",onBtnClickSoul);
         }
         else
         {
            (this.m_animationItemArr[this.m_tobeSelectSoul[0]] as ConquerAnimationItem).removeEventListener("click",onClickSoul);
         }
         (this.m_animationItemArr[this.m_tobeSelectSoul[0]] as ConquerAnimationItem).buttonMode = false;
         if(this.m_tobeSelectSoul[1] != null)
         {
            if(LoadingConf.g_isMobile)
            {
               (this.m_animationItemArr[this.m_tobeSelectSoul[1]] as ConquerAnimationItem).btnClick.removeEventListener("click",onBtnClickSoul);
            }
            else
            {
               (this.m_animationItemArr[this.m_tobeSelectSoul[1]] as ConquerAnimationItem).removeEventListener("click",onClickSoul);
            }
            (this.m_animationItemArr[this.m_tobeSelectSoul[1]] as ConquerAnimationItem).btnClick.removeEventListener("click",onBtnClickSoul);
            (this.m_animationItemArr[this.m_tobeSelectSoul[1]] as ConquerAnimationItem).buttonMode = false;
         }
      }
      
      public function changeSoul() : void
      {
         this.changeHalfBodyData();
         playSoulHalfBody();
         this.m_mcSoulWordAnimation.visible = false;
      }
      
      private function playSoulHalfBody() : void
      {
         this.m_mcSoulHalfBody.gotoAndPlay(1);
         if(LoadingConf.g_isMobile)
         {
            this.addEventListener("enterFrame",handlerSoulHalfBody);
         }
         else
         {
            this.m_mcSoulHalfBody.addEventListener("STOP",onHalfBodyAnimationComplete);
         }
      }
      
      private function handlerSoulHalfBody(param1:Event) : void
      {
         if(this.m_mcSoulHalfBody.currentFrame == this.m_mcSoulHalfBody.totalFrames)
         {
            this.removeEventListener("enterFrame",handlerSoulHalfBody);
            this.m_mcSoulHalfBody.stop();
            onHalfBodyAnimationComplete(null);
         }
      }
      
      private function onHalfBodyAnimationComplete(param1:Event) : void
      {
         if(param1)
         {
            (param1.target as MovieClip).removeEventListener("STOP",onHalfBodyAnimationComplete);
         }
         this.m_mcSoulWordAnimation.visible = true;
         this.m_mcSoulWordAnimation.gotoAndPlay(1);
         if(LoadingConf.g_isMobile)
         {
            this.addEventListener("enterFrame",handlerSoulWord);
         }
      }
      
      private function handlerSoulWord(param1:Event) : void
      {
         if(this.m_mcSoulWordAnimation.currentFrame == this.m_mcSoulWordAnimation.totalFrames)
         {
            this.removeEventListener("enterFrame",handlerSoulWord);
            this.m_mcSoulWordAnimation.stop();
         }
      }
      
      override public function hide() : void
      {
         this.removeAllListener();
         super.hide();
      }
      
      private function changeHalfBody(param1:SoulAvatarData) : void
      {
         this.m_halfBodyBitmap.getBitmapDataByStr(param1.gaineName);
         this.m_halfBodyBitmap.x = param1.gaineX;
         this.m_halfBodyBitmap.y = param1.gaineY;
      }
      
      private function changeHalfBodyData() : void
      {
         var _loc1_:SoulAvatarData = null;
         var _loc2_:OneConquerPass = ConquerControl.getInstance().config.getOneConquerPassBYidAndType(this.m_selectedSoul + 1,ConquerControl.m_type);
         if(ConquerControl.m_type == 1)
         {
            _loc1_ = DataSoulAvatarControl.getInstance().getSoulAvata(_loc2_.bossId);
            m_textSoulName.text = _loc1_.name;
            this.changeHalfBody(_loc1_);
            this.m_txtSoulWordText.text = _loc2_.words;
            m_mcSoulHalfBody.x = 200;
            m_mcSoulHalfBody.y = -10;
         }
         else if(ConquerControl.m_type == 3)
         {
            m_textSoulName.text = _loc2_.bossName;
            this.m_txtSoulWordText.text = _loc2_.words;
            changeMonsterHalfBody(_loc2_.bossBodyImage);
            m_mcSoulHalfBody.x = _loc2_.monX;
            m_mcSoulHalfBody.y = _loc2_.monY;
         }
         else
         {
            m_textSoulName.text = _loc2_.bossName;
            this.m_txtSoulWordText.text = _loc2_.words;
            changeMonsterHalfBody(_loc2_.bossBodyImage);
            m_mcSoulHalfBody.x = _loc2_.monX;
            m_mcSoulHalfBody.y = _loc2_.monY;
         }
      }
      
      private function changeMonsterHalfBody(param1:String) : void
      {
         this.m_halfBodyBitmap.getBitmapDataByStr(param1);
      }
      
      private function updateAllSmallHead() : void
      {
         var _loc1_:* = null;
         var _loc3_:OneConquerPass = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         if(this.m_animationItemArr != null)
         {
            _loc2_ = int(this.m_animationItemArr.length);
            _loc4_ = 0;
            while(_loc4_ < _loc2_)
            {
               _loc3_ = ConquerControl.getInstance().config.getOneConquerPassBYidAndType(_loc4_ + 1,ConquerControl.m_type);
               m_animationItemArr[_loc4_].setSoulHead(_loc3_.bossImage);
               _loc4_++;
            }
         }
      }
   }
}

