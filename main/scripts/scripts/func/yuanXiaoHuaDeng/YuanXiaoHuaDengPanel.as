package func.yuanXiaoHuaDeng
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import control.mouse.IStateMouse;
   import control.mouse.MouseControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import func.luckySoul.LuckySoulControl;
   import func.mallActivity.MallMainViewControl;
   import func.theRevenant.TheRevenantControl;
   import ui.commonComponent.CommonWindow;
   import ui.topButton.TopButtonControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.easing.TweenUtil;
   
   public class YuanXiaoHuaDengPanel extends CommonWindow
   {
      
      private const ITEM_NUM:int = 6;
      
      private var m_leftTimes:F_label;
      
      private var m_btnStart:F_button;
      
      private var m_btnStartTen:F_button;
      
      private var m_soulAvatar:Vector.<ResetBitmap>;
      
      private var m_mcprogress:MovieClip;
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_mc3:MovieClip;
      
      private var m_mcMark:MovieClip;
      
      private var m_mcList:Array;
      
      private var m_mcGridList:Array;
      
      private var m_gridList:Array;
      
      private var m_textHuaDengNum:TextField;
      
      private var m_curStateMouse:IStateMouse;
      
      private var m_grid:F_absGrid;
      
      private var m_num:int;
      
      private var m_gold:int;
      
      private var m_gunziEffVec:Vector.<MovieClip>;
      
      private var m_help:F_itemTip;
      
      private var m_btnShop:F_button;
      
      private var m_btnMall:F_button;
      
      private var m_mcLottery:MovieClip;
      
      private var m_txtDesc:TextField;
      
      private var m_txtLeftTime:TextField;
      
      private var m_txtDate:TextField;
      
      private var m_btnClose:F_button;
      
      private var m_lotteryVec:Vector.<F_absGrid>;
      
      private var _index:int;
      
      private var _tageNum:int;
      
      private var _num:int;
      
      public function YuanXiaoHuaDengPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc8_:int = 0;
         var _loc2_:F_absGrid = null;
         var _loc10_:MovieClip = null;
         var _loc3_:MovieClip = null;
         var _loc9_:MovieClip = null;
         var _loc11_:MovieClip = null;
         var _loc4_:ResetBitmap = null;
         _loc8_ = 0;
         var _loc5_:Array = null;
         var _loc6_:Array = null;
         super.abs_initChildrenName();
         m_mainView.x = 354;
         m_mainView.y = -63;
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByEvent("LOTTERY");
         m_leftTimes = new F_label(m_mainView["fla_txtLeftTimes"] as TextField);
         m_leftTimes.bold = true;
         m_btnStart = new F_button(m_mainView["fla_btnStart"] as SimpleButton);
         m_btnStart.addEventListener("click",onStartStratch);
         m_btnStartTen = new F_button(m_mainView["fla_btnStartTen"] as SimpleButton);
         m_btnStartTen.addEventListener("click",onStartTen);
         m_textHuaDengNum = m_mainView["fla_txtHuaDengNum"];
         m_mcList = [];
         m_mcGridList = [];
         m_gridList = [];
         m_soulAvatar = new Vector.<ResetBitmap>();
         m_gunziEffVec = new Vector.<MovieClip>();
         _loc8_ = 0;
         while(_loc8_ < 6)
         {
            if(_loc8_ < 3)
            {
               _loc2_ = new F_absGrid(0,m_mainView["fla_grid" + _loc8_]);
               switch(_loc8_)
               {
                  case 0:
                  case 1:
               }
               _loc10_ = m_mainView["fla_mcGrid" + _loc8_];
               _loc3_ = m_mainView["fla_mcGridEff" + _loc8_];
               m_gridList.push(_loc2_);
               m_mcGridList.push([_loc10_,_loc3_]);
            }
            _loc9_ = m_mainView["fla_mcItem" + _loc8_]["fla_mc1"];
            _loc11_ = m_mainView["fla_mcItem" + _loc8_]["fla_iconHolder"];
            _loc4_ = new ResetBitmap();
            _loc4_.x = _loc11_.x - 38;
            _loc11_.addChild(_loc4_);
            m_soulAvatar.push(_loc4_);
            m_mcList.push(_loc9_);
            m_gunziEffVec.push(m_mainView["fla_mcItem" + _loc8_]);
            m_gunziEffVec[_loc8_].gotoAndStop(1);
            _loc8_++;
         }
         m_curStateMouse = MouseControl.getInstance().stateStrach;
         m_num = LuckySoulControl.getInstance().totalGold / 30;
         m_gold = LuckySoulControl.getInstance().myGold;
         m_leftTimes.text = m_gold.toString();
         m_textHuaDengNum.htmlText = m_num - m_gold;
         m_help = new F_itemTip(m_mainView["fla_btnHelp"]);
         m_help.tipWidth = 320;
         m_help.tipContent = "奖励说明：\n每次开启获得不同数量的贝壳，可以得到对应奖励及其概率如下。\n" + LuckySoulControl.getInstance().getRatioDesc();
         m_btnShop = new F_button(m_mainView["fla_btnShop"] as SimpleButton);
         m_btnShop.addEventListener("click",onShop);
         m_btnMall = new F_button(m_mainView["fla_btnGoMall"] as SimpleButton);
         m_btnMall.addEventListener("click",onMall);
         m_txtDate = m_mainView["fla_txtDate"];
         m_mcLottery = m_mainView["fla_mcLottery"];
         m_mcLottery.visible = false;
         m_txtDesc = m_mcLottery["fla_txtDesc"];
         m_txtLeftTime = m_mcLottery["fla_txtTime"];
         m_btnClose = new F_button(m_mcLottery["fla_btnClose"] as SimpleButton);
         m_btnClose.addEventListener("click",onCloseLottery);
         m_lotteryVec = new Vector.<F_absGrid>();
         _loc8_ = 0;
         while(_loc8_ < 10)
         {
            m_lotteryVec.push(new F_absGrid(0,m_mcLottery["fla_grid" + (_loc8_ + 1)]));
            m_lotteryVec[_loc8_].visible = false;
            _loc8_++;
         }
         var _loc12_:String = _loc1_["Param4"];
         var _loc7_:Array = _loc12_.split(";");
         _loc5_ = [];
         _loc6_ = [];
         _loc5_ = _loc7_[0].split(",");
         _loc6_ = _loc7_[1].split(",");
         m_txtDate.text = _loc5_[0] + "." + _loc5_[1] + "~" + _loc6_[0] + "." + _loc6_[1];
      }
      
      private function onCloseLottery(param1:MouseEvent) : void
      {
         this.closeLottery();
      }
      
      public function closeLottery() : void
      {
         var _loc1_:int = 0;
         m_mcLottery.visible = false;
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            m_lotteryVec[_loc1_].visible = false;
            _loc1_++;
         }
         LuckySoulControl.getInstance().m_deltaTime = 0;
         LuckySoulControl.getInstance().m_lotteryState = false;
      }
      
      public function setLotteryData(param1:int, param2:String, param3:Array) : void
      {
         var _loc4_:int = 0;
         var _loc5_:PropBaseData = null;
         if(LuckySoulControl.getInstance().m_lotteryType != 1)
         {
            return;
         }
         _loc4_ = 0;
         while(_loc4_ < 10)
         {
            m_lotteryVec[_loc4_].visible = false;
            _loc4_++;
         }
         LuckySoulControl.getInstance().m_deltaTime = 0;
         m_mcLottery.visible = true;
         LuckySoulControl.getInstance().m_lotteryState = true;
         m_txtLeftTime.text = "6s后关闭界面";
         m_txtDesc.text = param2;
         if(param3 != null)
         {
            _loc5_ = GameData.g_propList.getProp(param3[0]);
            _loc5_.curHeapNum = param3[1];
            m_lotteryVec[2].visible = true;
            m_lotteryVec[2].addOrUpdateIcon(_loc5_);
         }
         LuckySoulControl.getInstance().m_lotteryType = 0;
      }
      
      public function setLotteryDataTen() : void
      {
         var _loc4_:int = 0;
         var _loc8_:PropBaseData = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:String = null;
         closeLottery();
         if(LuckySoulControl.getInstance().m_lotteryType != 2)
         {
            return;
         }
         m_mcLottery.visible = true;
         LuckySoulControl.getInstance().m_lotteryState = true;
         m_txtLeftTime.text = "6s后关闭界面";
         var _loc1_:Array = LuckySoulControl.getInstance().m_rewardTen;
         var _loc2_:Array = LuckySoulControl.getInstance().PRIZE_REWARD;
         var _loc7_:int = 99;
         var _loc3_:Array = [];
         if(_loc1_.length > 1)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc1_.length)
            {
               _loc8_ = _loc1_[_loc4_];
               m_lotteryVec[_loc4_].visible = true;
               m_lotteryVec[_loc4_].addOrUpdateIcon(_loc8_);
               _loc5_ = 0;
               while(_loc5_ < _loc2_.length)
               {
                  if(_loc8_.id == _loc2_[_loc5_][0])
                  {
                     _loc3_.push(_loc5_ + 1);
                  }
                  _loc5_++;
               }
               _loc4_++;
            }
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               if(_loc7_ >= _loc3_[_loc6_])
               {
                  _loc7_ = int(_loc3_[_loc6_]);
               }
               _loc6_++;
            }
            _loc9_ = "恭喜你！获得" + LuckySoulControl.getInstance().PRIZE_NAME[_loc7_ - 1] + "等奖";
            m_txtDesc.text = _loc9_;
         }
         LuckySoulControl.getInstance().m_lotteryType = 0;
      }
      
      public function setCloseTime(param1:int) : void
      {
         m_txtLeftTime.text = param1 + 1 + "s后关闭界面";
      }
      
      private function onMall(param1:MouseEvent) : void
      {
         MallMainViewControl.getInstance().openToTab(1,1);
      }
      
      private function onShop(param1:MouseEvent) : void
      {
         TheRevenantControl.getInstance().openShopPanel("LOTTERY");
      }
      
      private function onReward(param1:MouseEvent) : void
      {
      }
      
      private function onStartStratch(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         if(LuckySoulControl.getInstance().requestReward())
         {
            LuckySoulControl.getInstance().m_lotteryType = 1;
            _tageNum = 0;
            LuckySoulControl.isStratching = true;
            m_btnStart.visible = false;
            m_btnStartTen.visible = false;
            _loc2_ = 0;
            while(_loc2_ < 6)
            {
               m_soulAvatar[_loc2_].visible = false;
               _loc2_++;
            }
            this.updateData();
            _loc2_ = 0;
            while(_loc2_ < 6)
            {
               m_mcList[_loc2_].alpha = 1;
               m_mcList[_loc2_].addEventListener("mouseOver",onMouseOver);
               m_mcList[_loc2_].addEventListener("COMPLETE",onStratchComplete);
               _loc2_++;
            }
         }
      }
      
      private function onStartTen(param1:MouseEvent) : void
      {
         if(LuckySoulControl.getInstance().requestRewardTen())
         {
            LuckySoulControl.getInstance().m_lotteryType = 2;
            LuckySoulControl.isStratching = false;
            this.updateData();
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         _index = m_mcList.indexOf(MovieClip(param1.currentTarget));
         if(m_mcList[_index].alpha != 0)
         {
            TweenUtil.tweenTo(m_mcList[_index],1,{
               "alpha":0,
               "onComplete":lightDown
            });
         }
      }
      
      private function lightDown(param1:*) : void
      {
         _tageNum = _tageNum + 1;
         if(_tageNum == 6)
         {
            m_mcList[_index].dispatchEvent(new Event("COMPLETE"));
         }
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         MouseControl.getInstance().switchState(MouseControl.getInstance().m_stateNormal);
      }
      
      private function onStratchComplete(param1:Event) : void
      {
         var _loc2_:int = 0;
         LuckySoulControl.isStratching = false;
         m_btnStart.visible = true;
         m_btnStartTen.visible = true;
         LuckySoulControl.getInstance().showReward();
         this.updateData();
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            m_mcList[_loc2_].removeEventListener("mouseOver",onMouseOver);
            _loc2_++;
         }
         MouseControl.getInstance().switchState(MouseControl.getInstance().m_stateNormal);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SeaPickBottle";
         mainViewClass = "SJ_SeaPickBottle_Main";
         hasMask = true;
         m_barType = 2;
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         this.updateData();
      }
      
      private function updateData() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         _num = LuckySoulControl.getInstance().totalGold / 30;
         var _loc2_:int = LuckySoulControl.getInstance().myGold;
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            _loc1_ = LuckySoulControl.getInstance().getReward(1 + _loc3_);
            _loc3_++;
         }
         this.updateMyGold(_loc2_);
      }
      
      private function getEffect(param1:int) : int
      {
         if(param1 >= 400)
         {
            return 3;
         }
         if(param1 >= 175)
         {
            return 2;
         }
         if(param1 >= 50)
         {
            return 1;
         }
         return 0;
      }
      
      private function updateMyGold(param1:int) : void
      {
         m_leftTimes.text = param1.toString();
         m_textHuaDengNum.htmlText = _num - param1;
      }
      
      public function updateSoulAvatar(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:String = null;
         _loc3_ = 0;
         while(_loc3_ < 6)
         {
            _loc2_ = param1[_loc3_];
            if(_loc2_)
            {
               _loc4_ = DataSoulAvatarControl.getInstance().getBattleAvatar(int(_loc2_[0]));
               if(_loc4_)
               {
                  m_soulAvatar[_loc3_].getBitmapDataByStr(_loc4_);
                  if(_loc2_[1] == 0)
                  {
                     m_soulAvatar[_loc3_].filters = [];
                  }
                  else if(_loc2_[1] == 1)
                  {
                     m_soulAvatar[_loc3_].filters = [new GlowFilter(16776960,1,30,30,1)];
                  }
                  if(_loc4_ == "avatar_activity_tangguo1")
                  {
                     m_soulAvatar[_loc3_].y = -15;
                     m_soulAvatar[_loc3_].x = -10;
                  }
                  else
                  {
                     m_soulAvatar[_loc3_].y = -40;
                     m_soulAvatar[_loc3_].x = -20;
                  }
               }
            }
            _loc3_++;
         }
      }
      
      public function AnimationStart() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_gunziEffVec[_loc1_].addEventListener("enterFrame",onEnterFrame);
            m_gunziEffVec[_loc1_].gotoAndPlay(1);
            _loc1_++;
         }
         this.startToFly();
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.currentFrame < _loc2_.totalFrames - 1)
         {
            _loc3_ = 0;
            while(_loc3_ < 6)
            {
               m_soulAvatar[_loc3_].visible = false;
               _loc3_++;
            }
         }
         else
         {
            _loc3_ = 0;
            while(_loc3_ < 6)
            {
               m_soulAvatar[_loc3_].visible = true;
               _loc3_++;
            }
         }
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            _loc2_.gotoAndStop(_loc2_.totalFrames);
            _loc2_.removeEventListener("enterFrame",onEnterFrame);
         }
      }
      
      private function enableButton() : void
      {
         LuckySoulControl.isStratching = false;
         m_btnStart.visible = true;
         m_btnStartTen.visible = true;
      }
      
      private function startToFly() : void
      {
         setTimeout(function():void
         {
            enableButton();
         },1000);
         setTimeout(function():void
         {
            LuckySoulControl.getInstance().showReward();
         },1000);
         this.updateData();
      }
   }
}

