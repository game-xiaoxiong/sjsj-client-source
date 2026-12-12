package newFunc.iceCreamParty
{
   import cfg.Global;
   import control.AchieveRewardControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import debuge.SoulSkillAnimationController;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import func.drawlots.GirdItem;
   import func.fishinginsongjiang.FishingInSongJiangControll;
   import func.theRevenant.TheRevenantControl;
   import ui.commonComponent.CommonWindow;
   import ui.newGuide.panel.GuideSoulSkillAnimation;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.easing.TweenUtil;
   
   public class IceCreamPartyPanel extends CommonWindow
   {
      
      private static var DICE_ID:int = 30166;
      
      private static var ITEM_ID:int = 30167;
      
      private static var GRID_NUM:int = 34;
      
      private static var STORY_ID:Array = [160501,160511,160521,160501,160511,160521,160501,160511,160521,160511];
      
      private var m_gridVec:Vector.<MovieClip>;
      
      private var m_pointVec:Vector.<MovieClip>;
      
      private var m_mcDice:MovieClip;
      
      private var SOUL_ID:int;
      
      private var WALK_SPEED:int = 150;
      
      private var m_btnDice1:SimpleButton;
      
      private var m_btnDice5:SimpleButton;
      
      private var m_txt1:TextField;
      
      private var m_txt5:TextField;
      
      private var m_mcDoubleTips:MovieClip;
      
      private var m_itemGrid:F_absGrid;
      
      private var m_diceGrid:F_absGrid;
      
      private var m_itemProp:PropBaseData;
      
      private var m_diceProp:PropBaseData;
      
      private var m_walk:Boolean = Boolean;
      
      private var m_avatarAnimation:GuideSoulSkillAnimation;
      
      private var m_mcContainer:MovieClip;
      
      private var m_container:MovieClip;
      
      private var m_gridIndex:int = 1;
      
      private var m_avatarDir:int;
      
      private var isThrow:Boolean;
      
      private var m_dicePoint:int;
      
      private var m_hasHandledGridEvent:Boolean;
      
      private var m_playStory:Boolean;
      
      private var m_btnShop:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_gridRewardVec:Vector.<GirdItem>;
      
      private var m_txtProVec:Vector.<TextField>;
      
      private var m_mcProgress:MovieClip;
      
      private var m_txtTotalCount:TextField;
      
      private var m_txtMaterialCount:TextField;
      
      private var m_btnAdd:SimpleButton;
      
      private var m_selectBoxIndex:int;
      
      private var m_checkboxGroup:MovieClip;
      
      private var m_normal:MovieClip;
      
      private var m_select:MovieClip;
      
      private var COUNT:Array = [];
      
      private var FRAME:Array = [15,35,55,75,100];
      
      private var m_point:int;
      
      private var m_data:Array = [];
      
      public function IceCreamPartyPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Object = null;
         _loc2_ = 0;
         _loc1_ = null;
         super.abs_initChildrenName();
         m_btnDice1 = m_mainView["fla_btnDice1"];
         m_btnDice1.addEventListener("click",onClickDice1);
         m_btnDice5 = m_mainView["fla_btnDice5"];
         m_btnDice5.addEventListener("click",onClickDice5);
         m_btnShop = m_mainView["fla_btnShop"];
         m_btnShop.addEventListener("click",onShop);
         m_mcDoubleTips = m_mainView["fla_moDoubleTips"];
         m_mcDoubleTips.visible = false;
         m_itemGrid = new F_absGrid(1,m_mainView["fla_itemGrid"]);
         m_diceGrid = new F_absGrid(1,m_mainView["fla_diceGrid"]);
         this.m_diceProp = GameData.g_propList.getProp(DICE_ID);
         this.m_itemProp = GameData.g_propList.getProp(ITEM_ID);
         m_itemGrid.addOrUpdateIcon(this.m_itemProp);
         m_diceGrid.addOrUpdateIcon(this.m_diceProp);
         m_gridVec = new Vector.<MovieClip>();
         m_pointVec = new Vector.<MovieClip>();
         _loc2_ = 1;
         while(_loc2_ <= GRID_NUM)
         {
            m_gridVec.push(m_mainView["fla_mcGrid" + _loc2_]);
            _loc1_ = IceCreamPartyControl.getInstance().getMonopolyDataById(_loc2_);
            m_gridVec[_loc2_ - 1].gotoAndStop(int(_loc1_["Event"]));
            m_pointVec.push(m_mainView["fla_mcPoint" + _loc2_]);
            _loc2_++;
         }
         m_mcDice = m_mainView["fla_mcDice"];
         m_mcDice.gotoAndStop(1);
         m_mcDice.visible = false;
         m_mcContainer = m_mainView["fla_mcContainer"];
         m_mcContainer.visible = false;
         resetAvatarAnimation();
         Global.g_LocalEvents.addEventListener("updateActivityNum",updateActivityCount);
         m_tip = new F_itemTip(m_mainView["Fla_btnTip"]);
         m_tip.tipWidth = 420;
         m_tip.tipContent = "<font color=\'#00FF00\'>夏日漫游活动规则：</font>\n<font color=\'#00FF00\'>1.</font>每次投掷骰子后，角色将根据点数前进相应步数，并立即触发所在格子的奖励或随机事件。\n<font color=\'#00FF00\'>2.</font>参与篝火狂欢活动，或消耗元宝直接购买，即可获得夏日骰子。\n<font color=\'#00FF00\'>3.</font>完成指定的投掷次数，即可领取对应的阶段奖励。\n<font color=\'#00FF00\'>4.</font>游玩过程中积累的椰香奶糕，可在乐园商店中兑换各种精美道具。\n" + IceCreamPartyControl.getInstance().getRatioDesc();
         m_gridRewardVec = new Vector.<GirdItem>();
         m_txtProVec = new Vector.<TextField>();
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            m_gridRewardVec.push(new GirdItem(m_mainView["fla_mcGridReward" + (_loc2_ + 1)],_loc2_ + 1,7));
            m_txtProVec.push(m_mainView["fla_txtPro" + (_loc2_ + 1)]);
            _loc1_ = IceCreamPartyControl.getInstance().getMonopolyDataById(1);
            COUNT = String(_loc1_["ProArr"]).split(",");
            _loc2_++;
         }
         m_mcProgress = m_mainView["fla_mcProgress"];
         m_mcProgress.gotoAndStop(1);
         m_txtTotalCount = m_mainView["fla_mcTotalCount"]["fla_txtTotalCount"];
         m_txtTotalCount.text = "0";
         m_txtMaterialCount = m_mainView["fla_mcMaterial"]["fla_txtMaterial"];
         m_txtMaterialCount.text = "0";
         m_btnAdd = m_mainView["fla_mcMaterial"]["fla_btnAdd"];
         m_btnAdd.addEventListener("click",onBuy);
         m_txt1 = m_mainView["fla_txt1"];
         m_txt1.text = "";
         m_txt5 = m_mainView["fla_txt5"];
         m_txt5.text = "";
         m_checkboxGroup = m_mainView["fla_checkBoxAll"] as MovieClip;
         m_checkboxGroup.addEventListener("click",onSelect);
         m_normal = m_checkboxGroup["normal"];
         m_normal.visible = false;
         m_select = m_checkboxGroup["select"];
         m_select.visible = false;
         m_selectBoxIndex = 1;
      }
      
      private function resetAvatarAnimation() : void
      {
         var _loc1_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         if(!_loc1_)
         {
            return;
         }
         if(m_avatarAnimation && m_avatarAnimation.parent == m_mcContainer)
         {
            m_mcContainer.removeChild(m_avatarAnimation);
         }
         SOUL_ID = _loc1_.itemId;
         m_avatarAnimation = SoulSkillAnimationController.instance.getSoulSkillAnimation(SOUL_ID,10410201);
         m_avatarAnimation.setShadowScale(0.5);
         m_avatarAnimation.scaleX = 0.8;
         m_avatarAnimation.scaleY = 0.8;
         m_avatarAnimation.scaleZ = 0.8;
         m_avatarAnimation.resetPlayerData();
         m_mcContainer.addChild(m_avatarAnimation);
         m_mcContainer.visible = false;
         m_avatarAnimation.onStand();
      }
      
      private function refreshAvatarAnimation() : void
      {
         var _loc1_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         if(!_loc1_)
         {
            return;
         }
         if(!m_avatarAnimation || SOUL_ID != _loc1_.itemId)
         {
            resetAvatarAnimation();
         }
      }
      
      private function updateActivityCount(param1:Event = null) : void
      {
         var _loc3_:int = 0;
         var _loc2_:PropBaseData = null;
         if(!IceCreamPartyControl.getInstance().m_walking)
         {
            _loc3_ = FishingInSongJiangControll.instance.getResNum(ITEM_ID);
            _loc2_ = this.m_itemGrid.Icon.absIconData as PropBaseData;
            _loc2_.curHeapNum = _loc3_;
            if(_loc3_ > 0)
            {
               m_itemGrid.content.filters = null;
            }
            else
            {
               m_itemGrid.content.filters = ColorTool.FILTER_GREY_COLOR;
            }
            this.m_itemGrid.addOrUpdateIcon(_loc2_);
            m_txtMaterialCount.text = IceCreamPartyControl.getInstance().m_touziNum;
            m_txtTotalCount.text = IceCreamPartyControl.getInstance().m_totalCount;
            m_txt1.text = IceCreamPartyControl.getInstance().m_touziNum;
            m_txt5.text = int(IceCreamPartyControl.getInstance().m_touziNum / 5);
         }
      }
      
      private function onClickDice1(param1:MouseEvent) : void
      {
         if(this.isThrow || IceCreamPartyControl.getInstance().m_waitLotteryAnimation)
         {
            return;
         }
         IceCreamPartyControl.getInstance().lotteryType = 1;
         if(IceCreamPartyControl.getInstance().m_touziNum == 0)
         {
            PromptControl.getInstance().autoDestroyText("骰子数量不足");
            return;
         }
         m_hasHandledGridEvent = false;
         IceCreamPartySend.requestThrowMonopoly(1);
         this.isThrow = true;
         IceCreamPartyControl.getInstance().m_waitLotteryAnimation = true;
         IceCreamPartyControl.getInstance().m_walking = true;
         this.setThrowStatus();
      }
      
      private function onClickDice5(param1:MouseEvent) : void
      {
         if(this.isThrow || IceCreamPartyControl.getInstance().m_waitLotteryAnimation)
         {
            return;
         }
         IceCreamPartyControl.getInstance().lotteryType = 5;
         if(IceCreamPartyControl.getInstance().m_touziNum < 5)
         {
            PromptControl.getInstance().autoDestroyText("骰子数量不足");
            return;
         }
         m_hasHandledGridEvent = false;
         IceCreamPartySend.requestThrowMonopoly(5);
         this.isThrow = true;
         IceCreamPartyControl.getInstance().m_waitLotteryAnimation = true;
         IceCreamPartyControl.getInstance().m_walking = true;
         this.setThrowStatus();
      }
      
      private function onShop(param1:MouseEvent) : void
      {
         TheRevenantControl.getInstance().openShopPanel("MONOPOLY");
      }
      
      private function setThrowStatus() : void
      {
         this.m_btnDice1.filters = null;
         this.m_btnDice5.filters = null;
         if(this.isThrow || IceCreamPartyControl.getInstance().m_waitLotteryAnimation)
         {
            this.m_btnDice1.filters = ColorTool.FILTER_GREY_COLOR;
            this.m_btnDice5.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "IceCreamParty";
         mainViewClass = "IceCreamPartyPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         if(IceCreamPartyControl.getInstance().m_walking)
         {
            return;
         }
         super.hide();
         this.isThrow = false;
         IceCreamPartyControl.getInstance().m_walking = false;
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         refreshAvatarAnimation();
         update();
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_selectBoxIndex = IceCreamPartyControl.getInstance().m_isSkip;
         if(m_selectBoxIndex)
         {
            m_select.visible = true;
            m_normal.visible = false;
         }
         else
         {
            m_select.visible = false;
            m_normal.visible = true;
         }
         m_mcProgress.gotoAndStop(1);
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            m_gridRewardVec[_loc1_].update();
            m_txtProVec[_loc1_].text = COUNT[_loc1_];
            if(IceCreamPartyControl.getInstance().m_totalCount >= int(COUNT[_loc1_]))
            {
               m_mcProgress.gotoAndStop(this.FRAME[_loc1_]);
            }
            _loc1_++;
         }
         this.showDoubleTips();
         this.refreshGridData();
         if(!IceCreamPartyControl.getInstance().m_walking)
         {
            m_gridIndex = IceCreamPartyControl.getInstance().gridIndex;
            this.showAvatar();
            this.showGridReward(IceCreamPartyControl.getInstance().gridIndex);
         }
         this.setThrowStatus();
         this.updateActivityCount(null);
      }
      
      public function onStartWalk(param1:Array, param2:Boolean = true) : void
      {
         var _data:Array = param1;
         var _isFirstSegment:Boolean = param2;
         var onShowResult:* = function():void
         {
            m_mcDice.addFrameScript(26,null);
            m_mcDice.gotoAndStop(26 + m_dicePoint * 2);
            if(IceCreamPartyControl.getInstance().m_isSkip == 1)
            {
               skipToEnd(m_data);
               return;
            }
            avatarWalk();
         };
         m_data = _data;
         m_dicePoint = _data[0];
         var _needPlayDice:Boolean = m_dicePoint > 0;
         m_point = _needPlayDice ? m_dicePoint : _data[3];
         if(!_needPlayDice)
         {
            if(m_point < 0)
            {
               avatarBackWalk();
            }
            else
            {
               avatarWalk();
            }
            this.refreshGridData();
            return;
         }
         m_mcDice.visible = true;
         m_mcDice.addFrameScript(26,null);
         m_mcDice.addFrameScript(26,onShowResult);
         m_mcDice.gotoAndPlay(1);
         this.refreshGridData();
      }
      
      public function skipToEnd(param1:Array) : void
      {
         m_data = param1;
         m_point = 0;
         m_playStory = false;
         m_mcDice.gotoAndStop(26 + m_dicePoint * 2);
         m_gridIndex = IceCreamPartyControl.getInstance().gridIndex;
         this.showGridReward(this.m_gridIndex);
         this.showAvatar(true);
         IceCreamPartyControl.getInstance().completeSkipThrow();
      }
      
      private function avatarWalk() : void
      {
         var _loc4_:Number = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         m_avatarDir = 1;
         if(this.m_gridIndex >= 34)
         {
            this.m_gridIndex = 0;
         }
         var _loc5_:MovieClip = this.m_pointVec[this.m_gridIndex];
         _loc3_ = _loc5_.x - 100;
         _loc2_ = _loc5_.y - 180;
         var _loc1_:int = Point.distance(new Point(this.m_mcContainer.x,this.m_mcContainer.y),new Point(_loc3_,_loc2_));
         _loc4_ = _loc1_ / WALK_SPEED;
         if(_loc3_ < this.m_mcContainer.x)
         {
            m_avatarDir = -1;
         }
         this.m_point--;
         m_avatarAnimation.onWalk(m_avatarDir);
         if(_loc1_ <= 0)
         {
            this.m_mcContainer.x = _loc3_;
            this.m_mcContainer.y = _loc2_;
            this.m_gridIndex += 1;
            onAvatarWalkComplete(this.m_mcContainer);
            return;
         }
         TweenUtil.tweenTo(this.m_mcContainer,_loc4_,{
            "x":_loc3_,
            "y":_loc2_,
            "onComplete":onAvatarWalkComplete
         });
         this.m_gridIndex += 1;
      }
      
      private function avatarBackWalk() : void
      {
         var _loc5_:Number = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         m_avatarDir = 1;
         var _loc1_:int = this.m_gridIndex - 2;
         if(_loc1_ < 0)
         {
            _loc1_ = GRID_NUM - 1;
         }
         var _loc6_:MovieClip = this.m_pointVec[_loc1_];
         _loc4_ = _loc6_.x - 100;
         _loc3_ = _loc6_.y - 180;
         var _loc2_:int = Point.distance(new Point(this.m_mcContainer.x,this.m_mcContainer.y),new Point(_loc4_,_loc3_));
         _loc5_ = _loc2_ / WALK_SPEED;
         if(_loc4_ < this.m_mcContainer.x)
         {
            m_avatarDir = -1;
         }
         this.m_point++;
         m_avatarAnimation.onWalk(m_avatarDir);
         if(_loc2_ <= 0)
         {
            this.m_mcContainer.x = _loc4_;
            this.m_mcContainer.y = _loc3_;
            this.m_gridIndex -= 1;
            onAvatarWalkComplete(this.m_mcContainer);
            return;
         }
         TweenUtil.tweenTo(this.m_mcContainer,_loc5_,{
            "x":_loc4_,
            "y":_loc3_,
            "onComplete":onAvatarWalkComplete
         });
         this.m_gridIndex -= 1;
      }
      
      private function onAvatarWalkComplete(param1:*) : void
      {
         var _obj:* = param1;
         var onEvent:* = function():void
         {
            switch(_event - 2)
            {
               case 0:
                  if(IceCreamPartyControl.getInstance().isBackStartPoint)
                  {
                     PromptControl.getInstance().autoDestroyText("遇到随机事件：回到起点");
                  }
                  else if(IceCreamPartyControl.getInstance().addGrid == 999)
                  {
                     m_point = 0;
                     PromptControl.getInstance().autoDestroyText("再投掷一次骰子");
                  }
                  else if(IceCreamPartyControl.getInstance().addGrid > 0)
                  {
                     PromptControl.getInstance().autoDestroyText("遇到随机事件：前进" + IceCreamPartyControl.getInstance().addGrid + "步");
                  }
                  else
                  {
                     PromptControl.getInstance().autoDestroyText("遇到随机事件：后退" + Math.abs(IceCreamPartyControl.getInstance().addGrid) + "步");
                  }
                  if(m_playStory)
                  {
                     showResult();
                  }
                  break;
               case 1:
                  if(m_playStory)
                  {
                     showResult();
                  }
            }
            m_playStory = false;
         };
         var _event:int = int(m_data[4]);
         if(this.m_point != 0)
         {
            if(m_point < 0)
            {
               avatarBackWalk();
            }
            else
            {
               avatarWalk();
            }
         }
         else
         {
            m_gridIndex = m_data[2];
            m_avatarAnimation.onStand(m_avatarDir);
            this.showGridReward(this.m_gridIndex);
            if(m_hasHandledGridEvent || _event != 2 && _event != 3)
            {
               this.showResult();
               return;
            }
            m_hasHandledGridEvent = true;
            _event = int(m_data[4]);
            switch(_event - 1)
            {
               case 0:
                  this.showResult();
                  break;
               case 1:
                  m_playStory = true;
                  IceCreamPartyControl.getInstance().addGrid = int(m_data[5]);
                  m_data[4] = 1;
                  onEvent();
                  break;
               case 2:
                  m_playStory = true;
                  m_data[4] = 1;
                  onEvent();
                  break;
               default:
                  this.showResult();
            }
         }
      }
      
      private function showResult() : void
      {
         var _loc1_:PropBaseData = GameData.g_propList.getProp(IceCreamPartyControl.getInstance().itemId);
         if(_loc1_)
         {
            _loc1_.curHeapNum = IceCreamPartyControl.getInstance().itemCount;
            AchieveRewardControl.getInstance().openOneInfoPanel(_loc1_);
         }
         IceCreamPartyControl.getInstance().onWalkSegmentComplete();
      }
      
      public function finishThrow() : void
      {
         this.isThrow = false;
         this.setThrowStatus();
         IceCreamPartyControl.getInstance().m_walking = false;
         this.updateActivityCount(null);
         this.showAvatar(true);
         this.showDoubleTips();
      }
      
      private function showGridReward(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.m_gridVec.length)
         {
            this.m_gridVec[_loc2_].visible = _loc2_ != param1 - 1;
            _loc2_++;
         }
      }
      
      private function showAvatar(param1:Boolean = true) : void
      {
         var _loc2_:MovieClip = this.m_pointVec[IceCreamPartyControl.getInstance().gridIndex - 1];
         this.m_mcContainer.x = _loc2_.x - 100;
         this.m_mcContainer.y = _loc2_.y - 180;
         if(param1)
         {
            if(IceCreamPartyControl.getInstance().gridIndex >= 3 && IceCreamPartyControl.getInstance().gridIndex <= 19)
            {
               m_avatarAnimation.onStand(-1);
            }
            else
            {
               m_avatarAnimation.onStand();
            }
            m_mcContainer.visible = true;
         }
      }
      
      public function showDoubleTips() : void
      {
         this.m_mcDoubleTips.visible = IceCreamPartyControl.getInstance().isDouble;
      }
      
      public function refreshGridData() : void
      {
         var _loc1_:PropBaseData = this.m_diceGrid.Icon.absIconData as PropBaseData;
         _loc1_.curHeapNum = IceCreamPartyControl.getInstance().m_touziNum;
         if(_loc1_.curHeapNum > 0)
         {
            m_diceGrid.content.filters = null;
         }
         else
         {
            m_diceGrid.content.filters = ColorTool.FILTER_GREY_COLOR;
         }
         this.m_diceGrid.addOrUpdateIcon(_loc1_);
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         _loc2_ = MallDataControl.getInstance().getMallDataByIndex(1696);
         ShopControl.getInstance().openBuyWindow(_loc2_.prop,2,0,_loc2_,true);
      }
      
      private function onSelect(param1:MouseEvent) : void
      {
         m_selectBoxIndex = !m_selectBoxIndex;
         IceCreamPartySend.requestMonopolySkip(m_selectBoxIndex);
      }
   }
}

