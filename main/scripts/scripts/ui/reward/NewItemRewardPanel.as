package ui.reward
{
   import cfg.Global;
   import control.HintTextControl;
   import control.MoneyControl;
   import control.gp.GPControl;
   import control.load.ResetBitmap;
   import control.mouse.icon.AbsIcon;
   import control.pass.normalPass.NormalPassData;
   import control.tip.TipControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import data.reward.REWARD_DATA;
   import data.soul.SoulSlotXmlData;
   import event.GameEvent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import net.protocol.pass.Send;
   import ui.properties.TypeSetting;
   import utils.ColorTool;
   import utils.easing.TweenUtil;
   import utils.fontStyleFormat.AnimationUtils;
   
   public class NewItemRewardPanel extends Sprite
   {
      
      protected var m_backGround:Shape;
      
      protected var m_main:Sprite;
      
      protected var m_geiliPanel:Sprite;
      
      public var isPopUp:Boolean;
      
      protected const DIC_TIME:Number = 0.5;
      
      protected const GEI_LI_X:int = 350;
      
      protected const GEI_LI_Y:int = 75;
      
      protected const JIANG_YOU_X:int = 350;
      
      protected const JIANG_YOU_Y:int = 75;
      
      private var m_avataArray:Array;
      
      protected var m_rewardData:REWARD_DATA;
      
      protected var m_timer:Timer;
      
      public function NewItemRewardPanel()
      {
         super();
         m_backGround = new Shape();
         m_backGround.graphics.beginFill(0,0.5);
         m_backGround.graphics.drawRect(0,0,1000,560);
         m_backGround.graphics.endFill();
         addChild(m_backGround);
         init();
         initEvent();
      }
      
      protected function init() : void
      {
         m_main = Global.g_ResourcesManager.getResForDisObj("NSJ_Reward_ItemRewardPanel_Spr") as Sprite;
         addChild(m_main);
         m_main["f_btnGroup"]["f_txtLeaveFreeTime"]["f_txtFreeChangeTime"].visible = true;
         showReselectButton(false);
         setReselectAble(false);
         (m_main["f_btnGroup"]["f_btnYes"]["f_time"] as TextField).mouseEnabled = false;
         m_timer = new Timer(1000);
         if(GameData.me.vipStatus == 1)
         {
            m_main["f_btnGroup"]["f_btnQuickBeVip"].visible = false;
         }
      }
      
      private function initEvent() : void
      {
         Global.g_LocalEvents.addEventListener("GAME_POINT_CHANGE",handleGamePointChange);
         m_main["f_btnGroup"]["f_btnReselect"].addEventListener("click",onClickReselect);
         m_main["f_btnGroup"]["f_btnYes"].addEventListener("click",onClickYes);
         m_main["f_btnGroup"]["f_btnQuickBeVip"].addEventListener("click",onClickQuickOpenVip);
      }
      
      public function showReselectButton(param1:Boolean) : void
      {
         if(param1)
         {
            m_main["f_btnGroup"]["f_btnReselect"].downState.getChildAt(0).visible = true;
            m_main["f_btnGroup"]["f_btnReselect"].downState.getChildAt(1).visible = false;
            m_main["f_btnGroup"]["f_btnReselect"].overState.getChildAt(0).visible = true;
            m_main["f_btnGroup"]["f_btnReselect"].overState.getChildAt(1).visible = false;
            m_main["f_btnGroup"]["f_btnReselect"].upState.getChildAt(0).visible = true;
            m_main["f_btnGroup"]["f_btnReselect"].upState.getChildAt(1).visible = false;
         }
         else
         {
            m_main["f_btnGroup"]["f_btnReselect"].downState.getChildAt(0).visible = false;
            m_main["f_btnGroup"]["f_btnReselect"].downState.getChildAt(1).visible = true;
            m_main["f_btnGroup"]["f_btnReselect"].overState.getChildAt(0).visible = false;
            m_main["f_btnGroup"]["f_btnReselect"].overState.getChildAt(1).visible = true;
            m_main["f_btnGroup"]["f_btnReselect"].upState.getChildAt(0).visible = false;
            m_main["f_btnGroup"]["f_btnReselect"].upState.getChildAt(1).visible = true;
         }
      }
      
      public function refreshCard() : void
      {
         closeAllCard();
         var _loc1_:int = 1;
         while(_loc1_ <= 4)
         {
            m_main["f_btnCard" + _loc1_].alpha = 1;
            m_main["f_btnCard" + _loc1_].addEventListener("click",onClickCard);
            m_main["f_btnCard" + _loc1_]["f_close"].visible = true;
            m_main["f_btnCard" + _loc1_]["f_open"].visible = true;
            m_main["f_btnCard" + _loc1_]["f_open"]["f_light"].visible = true;
            m_main["f_btnCard" + _loc1_]["f_open"]["f_dark"].visible = true;
            _loc1_++;
         }
         m_rewardData.resetItemList();
         setReselectAble(false);
         if(m_timer)
         {
            m_timer.reset();
            m_timer.repeatCount = 10;
            m_timer.addEventListener("timer",updateNumber);
            m_timer.addEventListener("timerComplete",timeOut);
            m_timer.start();
            updateNumber(null);
         }
      }
      
      protected function onClickReselect(param1:MouseEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Boolean = false;
         if(NormalPassData.gamePoint == 0)
         {
            _loc4_ = int(GameData.me.reRwardCount);
            _loc4_ = _loc4_ + 1;
            _loc4_ = _loc4_ * 2;
            if(_loc4_ > 8)
            {
               _loc4_ = 8;
            }
            if(MoneyControl.getInstance().gold < _loc4_)
            {
               HintTextControl.getInstance().showMsgById(619);
               return;
            }
            _loc2_ = true;
            if(_loc4_ >= 2 && PanelBuyGamePoint.notice)
            {
               EvaluateAndRewardControl.getInstance().OpenOrCloseBuyGamePoint();
               return;
            }
            Send.sendReSel();
         }
         closeAllCard();
         if(!_loc2_)
         {
            Send.sendReqRepick();
         }
         var _loc3_:int = 1;
         while(_loc3_ <= 4)
         {
            m_main["f_btnCard" + _loc3_].alpha = 1;
            m_main["f_btnCard" + _loc3_].addEventListener("click",onClickCard);
            m_main["f_btnCard" + _loc3_]["f_close"].visible = true;
            m_main["f_btnCard" + _loc3_]["f_open"].visible = true;
            m_main["f_btnCard" + _loc3_]["f_open"]["f_light"].visible = true;
            m_main["f_btnCard" + _loc3_]["f_open"]["f_dark"].visible = true;
            _loc3_++;
         }
         m_rewardData.resetItemList();
         setReselectAble(false);
         if(m_timer)
         {
            m_timer.reset();
            m_timer.repeatCount = 10;
            m_timer.addEventListener("timer",updateNumber);
            m_timer.addEventListener("timerComplete",timeOut);
            m_timer.start();
            updateNumber(null);
         }
      }
      
      protected function closeAllCard() : void
      {
      }
      
      protected function onClickYes(param1:MouseEvent) : void
      {
         Global.g_Stage.focus = null;
         EvaluateAndRewardControl.getInstance().CloseItemReward();
      }
      
      protected function onClickQuickOpenVip(param1:MouseEvent) : void
      {
         GPControl.getInstance().openQuickPayPanel();
      }
      
      protected function handleGamePointChange(param1:GameEvent) : void
      {
         resetFreeTime();
      }
      
      public function setData(param1:REWARD_DATA) : void
      {
         m_rewardData = param1;
         if(m_geiliPanel && m_main.contains(m_geiliPanel))
         {
            m_main.removeChild(m_geiliPanel);
         }
         m_geiliPanel = new Sprite();
         m_main.addChild(m_geiliPanel);
         resetFreeTime();
         setAvata();
         setGeiLi(param1);
         playAnimation();
      }
      
      private function resetFreeTime() : void
      {
         var _loc1_:int = 0;
         if(NormalPassData.gamePoint != 0)
         {
            m_main["f_btnGroup"]["f_txtLeaveFreeTime"].visible = true;
            m_main["f_btnGroup"]["f_txtLeaveFreeTime"]["f_txtFreeChangeTime"].text = NormalPassData.gamePoint;
            showReselectButton(false);
         }
         else
         {
            m_main["f_btnGroup"]["f_txtLeaveFreeTime"].visible = false;
            _loc1_ = (GameData.me.reRwardCount + 1) * 2;
            if(_loc1_ > 8)
            {
               _loc1_ = 8;
            }
            setUseGold(_loc1_);
         }
      }
      
      protected function setAvata() : void
      {
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:Object = null;
         var _loc6_:SoulSlotXmlData = null;
         var _loc3_:ResetBitmap = null;
         _loc5_ = 0;
         while(_loc5_ < m_rewardData.memberDamageOutput.length)
         {
            _loc1_ = int(m_main["f_head" + (_loc5_ + 1)].x);
            _loc2_ = int(m_main["f_head" + (_loc5_ + 1)].y);
            if(m_main["f_head" + (_loc5_ + 1)] && m_main.contains(m_main["f_head" + (_loc5_ + 1)]))
            {
               m_main.removeChild(m_main["f_head" + (_loc5_ + 1)]);
            }
            if(m_rewardData.memberDamageOutput[_loc5_]["playerId"] == GameData.me.id)
            {
               m_main["f_head" + (_loc5_ + 1)] = Global.g_ResourcesManager.getResForDisObj("NSJ_Reward_MainHead_Mc") as Sprite;
            }
            else
            {
               m_main["f_head" + (_loc5_ + 1)] = Global.g_ResourcesManager.getResForDisObj("NSJ_Reward_OtherHead_Mc") as Sprite;
            }
            m_main["f_head" + (_loc5_ + 1)].x = _loc1_;
            m_main["f_head" + (_loc5_ + 1)].y = _loc2_;
            m_main.addChild(m_main["f_head" + (_loc5_ + 1)]);
            _loc5_++;
         }
         if(m_avataArray)
         {
            _loc5_ = 0;
            while(_loc5_ < m_avataArray.length)
            {
               if(m_avataArray[_loc5_] is ResetBitmap && m_avataArray[_loc5_].parent)
               {
                  (m_avataArray[_loc5_] as ResetBitmap).parent.removeChild(m_avataArray[_loc5_] as ResetBitmap);
               }
               _loc5_++;
            }
         }
         m_avataArray = [];
         _loc5_ = 0;
         while(_loc5_ < m_rewardData.memberDamageOutput.length)
         {
            _loc4_ = EvaluateAndRewardControl.getInstance().m_teamProDataMap[m_rewardData.memberDamageOutput[_loc5_]["playerId"]];
            if(_loc4_)
            {
               _loc6_ = GameData.g_soulKeyBox.getValue(_loc4_.soulID);
               _loc3_ = new ResetBitmap(_loc6_.avatarSmall,15);
               m_avataArray.push(_loc3_);
               (m_main["f_head" + (_loc5_ + 1)]["f_head"] as MovieClip).addChild(_loc3_);
               _loc3_.x = 10;
               _loc3_.y = 9;
            }
            _loc5_++;
         }
      }
      
      protected function playAnimation() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < m_main.numChildren)
         {
            m_main.getChildAt(_loc1_).alpha = 0;
            _loc1_++;
         }
         showHead();
      }
      
      protected function showHead() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         _loc2_ = 1;
         while(_loc2_ <= m_rewardData.memberDamageOutput.length)
         {
            m_main["f_head" + _loc2_].alpha = 1;
            (m_main["f_head" + _loc2_] as MovieClip).gotoAndStop(1);
            _loc1_.push(m_main["f_head" + _loc2_]);
            _loc2_++;
         }
         AnimationUtils.playMovieClipArray(_loc1_,showGeiLi);
      }
      
      public function showGeiLi() : void
      {
         var _loc1_:DisplayObject = null;
         var _loc2_:int = 0;
         if(m_geiliPanel.numChildren == 0)
         {
            showBg(null);
            return;
         }
         TweenUtil.tweenTo(m_geiliPanel,0.5,{"alpha":1});
         while(_loc2_ < m_geiliPanel.numChildren - 1)
         {
            _loc1_ = m_geiliPanel.getChildAt(_loc2_);
            TweenUtil.tweenTo(_loc1_,0.5,{
               "alpha":1,
               "width":84,
               "height":57,
               "x":_loc1_.x + 60,
               "y":_loc1_.y + 30
            });
            _loc2_++;
         }
         _loc1_ = m_geiliPanel.getChildAt(_loc2_);
         TweenUtil.tweenTo(_loc1_,0.5,{
            "alpha":1,
            "width":84,
            "height":57,
            "x":_loc1_.x + 60,
            "y":_loc1_.y + 30,
            "onComplete":showBg
         });
      }
      
      protected function showBg(param1:DisplayObject) : void
      {
         m_main["f_bg"].alpha = 1;
         m_main["f_bg"].x = 1000;
         m_main["f_bg"].y = 73;
         TweenUtil.tweenTo(m_main["f_bg"],0.5,{
            "x":483,
            "onComplete":showLight
         });
      }
      
      protected function showLight(param1:DisplayObject) : void
      {
         m_main["f_light"].alpha = 0;
         TweenUtil.tweenTo(m_main["f_light"],0.5,{
            "alpha":1,
            "onComplete":showCard
         });
      }
      
      protected function showCard(param1:DisplayObject) : void
      {
         var _loc2_:int = 1;
         while(_loc2_ <= 4)
         {
            m_main["f_btnCard" + _loc2_].alpha = 1;
            m_main["f_btnCard" + _loc2_].addEventListener("click",onClickCard);
            _loc2_++;
         }
         TweenUtil.tweenTo(m_main["f_btnGroup"],0.5,{"alpha":1});
         m_timer.reset();
         m_timer.repeatCount = 10;
         m_timer.addEventListener("timer",updateNumber);
         m_timer.addEventListener("timerComplete",timeOut);
         m_timer.start();
         updateNumber(null);
      }
      
      protected function setReselectAble(param1:Boolean) : void
      {
         SimpleButton(m_main["f_btnGroup"]["f_btnReselect"]).mouseEnabled = param1;
         Sprite(m_main["f_btnGroup"]["f_btnYes"]).mouseEnabled = param1;
         Sprite(m_main["f_btnGroup"]["f_btnYes"]).mouseChildren = param1;
         if(param1)
         {
            m_main["f_btnGroup"]["f_btnReselect"].filters = [];
            m_main["f_btnGroup"]["f_btnYes"].filters = [];
         }
         else
         {
            m_main["f_btnGroup"]["f_btnReselect"].filters = ColorTool.FILTER_GREY_COLOR;
            m_main["f_btnGroup"]["f_btnYes"].filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      protected function updateNumber(param1:TimerEvent) : void
      {
         var _loc3_:int = 10 - m_timer.currentCount;
         var _loc2_:TextField = m_main["f_btnGroup"]["f_btnYes"]["f_time"];
         _loc2_.text = _loc3_.toString();
      }
      
      protected function timeOut(param1:TimerEvent) : void
      {
         var _loc2_:int = 0;
         m_timer.stop();
         m_timer.removeEventListener("timer",updateNumber);
         m_timer.removeEventListener("timerComplete",timeOut);
         Send.sendPassReward(1);
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            m_main["f_btnCard" + _loc2_].removeEventListener("click",onClickCard);
            _loc2_++;
         }
      }
      
      protected function onClickCard(param1:MouseEvent) : void
      {
         var _loc2_:int = int(String(param1.currentTarget.name).substring(9));
         Send.sendPassReward(_loc2_);
         var _loc3_:int = 1;
         while(_loc3_ <= 4)
         {
            m_main["f_btnCard" + _loc3_].removeEventListener("click",onClickCard);
            _loc3_++;
         }
         if(m_timer)
         {
            m_timer.stop();
            m_timer.removeEventListener("timer",updateNumber);
            m_timer.removeEventListener("timerComplete",timeOut);
         }
      }
      
      public function openMyBox(param1:int, param2:int, param3:int) : void
      {
         var _loc9_:PropBaseData = null;
         var _loc4_:* = null;
         var _loc6_:AbsIcon = null;
         setReselectAble(true);
         var _loc7_:PropFitData = GameData.g_propList.getProp(param3) as PropFitData;
         _loc7_.curHeapNum = param2;
         var _loc8_:int = 0;
         _loc8_ = 0;
         while(_loc8_ < m_rewardData.itemList.length)
         {
            _loc9_ = m_rewardData.itemList[_loc8_];
            if(_loc9_.ItemKind2 == 16)
            {
               if(_loc9_.itemId == param3 && _loc9_.soulBallQuality == param2)
               {
                  m_rewardData.itemFlag[_loc8_] = 1;
                  break;
               }
            }
            else if(_loc9_.itemId == param3 && _loc9_.curHeapNum == param2)
            {
               m_rewardData.itemFlag[_loc8_] = 1;
               break;
            }
            _loc8_++;
         }
         var _loc5_:int = 0;
         _loc8_ = 0;
         while(_loc8_ < 4)
         {
            if(_loc8_ == param1 - 1)
            {
               _loc6_ = new AbsIcon(_loc7_,TipControl.getInstance());
               m_main["f_btnCard" + param1]["f_close"].visible = false;
               m_main["f_btnCard" + param1]["f_open"]["f_dark"].visible = false;
               m_main["f_btnCard" + param1]["f_open"]["f_light"].visible = true;
               m_main["f_btnCard" + param1]["f_open"]["f_light"]["f_img"].removeChildAt(0);
               m_main["f_btnCard" + param1]["f_open"]["f_light"]["f_img"].addChild(_loc6_);
               if(_loc9_.ItemKind2 == 16)
               {
                  TextField(m_main["f_btnCard" + param1]["f_open"]["f_light"]["f_name"]).htmlText = TypeSetting.nameQuality("品质：" + _loc9_.soulBallQuality,_loc9_.quality);
               }
               else
               {
                  TextField(m_main["f_btnCard" + param1]["f_open"]["f_light"]["f_name"]).htmlText = TypeSetting.nameQuality(_loc7_.name,_loc7_.quality);
               }
               m_main["f_btnCard" + param1]["f_open"].x = m_main["f_btnCard" + param1]["f_open"].width / 2;
               m_main["f_btnCard" + param1]["f_open"].width = 1;
               TweenUtil.tweenTo(m_main["f_btnCard" + param1]["f_open"],0.5,{
                  "width":104,
                  "x":0
               });
               trace("抽奖物品点击的index是" + param1 + "实际是&&&&&&&&&&&&&&&&&&" + _loc7_.name);
            }
            else
            {
               if(m_rewardData.itemFlag[_loc5_] == 1)
               {
                  _loc5_++;
               }
               _loc9_ = m_rewardData.itemList[_loc5_++];
               _loc6_ = new AbsIcon(_loc9_,TipControl.getInstance());
               m_main["f_btnCard" + (_loc8_ + 1)]["f_close"].visible = false;
               m_main["f_btnCard" + (_loc8_ + 1)]["f_open"]["f_light"].visible = false;
               m_main["f_btnCard" + (_loc8_ + 1)]["f_open"]["f_dark"].visible = true;
               m_main["f_btnCard" + (_loc8_ + 1)]["f_open"]["f_dark"]["f_img"].removeChildAt(0);
               m_main["f_btnCard" + (_loc8_ + 1)]["f_open"]["f_dark"]["f_img"].addChild(_loc6_);
               if(_loc9_.ItemKind2 == 16)
               {
                  TextField(m_main["f_btnCard" + (_loc8_ + 1)]["f_open"]["f_dark"]["f_name"]).htmlText = TypeSetting.nameQuality("品质：" + _loc9_.soulBallQuality,_loc9_.quality);
               }
               else
               {
                  TextField(m_main["f_btnCard" + (_loc8_ + 1)]["f_open"]["f_dark"]["f_name"]).htmlText = TypeSetting.nameQuality(_loc9_.name,_loc9_.quality);
               }
               m_main["f_btnCard" + (_loc8_ + 1)]["f_open"].x = m_main["f_btnCard" + (_loc8_ + 1)]["f_open"].width / 2;
               m_main["f_btnCard" + (_loc8_ + 1)]["f_open"].width = 1;
               TweenUtil.tweenTo(m_main["f_btnCard" + (_loc8_ + 1)]["f_open"],0.5,{
                  "width":104,
                  "x":0
               });
               trace("抽奖物品实际是&&&&&&&&&&&&&&&&&&" + _loc9_.name);
            }
            _loc8_++;
         }
      }
      
      protected function showOtherCard(param1:DisplayObject) : void
      {
         var _loc2_:int = 1;
         while(_loc2_ <= 4)
         {
            m_main["f_btnCard" + _loc2_].visible = false;
            _loc2_++;
         }
         TweenUtil.tweenTo(m_main["f_btnGroup"],0.5,{"alpha":1});
      }
      
      protected function setGeiLi(param1:REWARD_DATA) : void
      {
         var _loc6_:int = 0;
         var _loc2_:Sprite = null;
         var _loc10_:Sprite = null;
         var _loc16_:MovieClip = null;
         var _loc4_:Object = null;
         var _loc11_:TextField = null;
         var _loc3_:int = -1;
         var _loc12_:int = 2147483647;
         var _loc17_:int = -1;
         var _loc8_:int = 2147483647;
         var _loc5_:int = -1;
         var _loc7_:int = 2147483647;
         _loc6_ = 0;
         while(_loc6_ < param1.memberDamageOutput.length)
         {
            if(param1.memberDamageOutput.length == 1)
            {
               break;
            }
            if(param1.memberDamageOutput[_loc6_]["bossDamage"] > _loc3_)
            {
               _loc3_ = int(param1.memberDamageOutput[_loc6_]["bossDamage"]);
            }
            if(param1.memberDamageOutput[_loc6_]["monsterDamage"] > _loc17_)
            {
               _loc17_ = int(param1.memberDamageOutput[_loc6_]["monsterDamage"]);
            }
            if(param1.memberDamageOutput[_loc6_]["hitnum"] > _loc5_)
            {
               _loc5_ = int(param1.memberDamageOutput[_loc6_]["hitnum"]);
            }
            if(param1.memberDamageOutput[_loc6_]["bossDamage"] < _loc12_)
            {
               _loc12_ = int(param1.memberDamageOutput[_loc6_]["bossDamage"]);
            }
            if(param1.memberDamageOutput[_loc6_]["monsterDamage"] < _loc8_)
            {
               _loc8_ = int(param1.memberDamageOutput[_loc6_]["monsterDamage"]);
            }
            if(param1.memberDamageOutput[_loc6_]["hitnum"] < _loc7_)
            {
               _loc7_ = int(param1.memberDamageOutput[_loc6_]["hitnum"]);
            }
            _loc6_++;
         }
         var _loc9_:Array = [0,0,0,0];
         var _loc13_:Array = [0,0,0,0];
         var _loc14_:Boolean = false;
         var _loc15_:Boolean = false;
         _loc6_ = 0;
         while(_loc6_ < param1.memberDamageOutput.length)
         {
            if(param1.memberDamageOutput[_loc6_]["bossDamage"] == _loc3_)
            {
               _loc9_[_loc6_]++;
            }
            if(param1.memberDamageOutput[_loc6_]["monsterDamage"] == _loc17_)
            {
               _loc9_[_loc6_]++;
            }
            if(param1.memberDamageOutput[_loc6_]["hitnum"] == _loc5_)
            {
               _loc9_[_loc6_]++;
            }
            if(param1.memberDamageOutput[_loc6_]["bossDamage"] == _loc12_)
            {
               _loc13_[_loc6_]++;
            }
            if(param1.memberDamageOutput[_loc6_]["monsterDamage"] == _loc8_)
            {
               _loc13_[_loc6_]++;
            }
            if(param1.memberDamageOutput[_loc6_]["hitnum"] == _loc7_)
            {
               _loc13_[_loc6_]++;
            }
            if(_loc9_[_loc6_] == 3)
            {
               _loc2_ = Global.g_ResourcesManager.getResForDisObj("NSJ_Reward_GeiLi") as Sprite;
               m_geiliPanel.addChild(_loc2_);
               _loc2_.width = 420;
               _loc2_.height = 285;
               _loc2_.x = 350;
               _loc2_.y = 75 + _loc6_ * 100;
               _loc14_ = true;
            }
            else if(_loc13_[_loc6_] == 3)
            {
               _loc10_ = Global.g_ResourcesManager.getResForDisObj("NSJ_Reward_JiangYou") as Sprite;
               m_geiliPanel.addChild(_loc10_);
               _loc10_.width = 252;
               _loc10_.height = 171;
               _loc10_.x = 350;
               _loc10_.y = 75 + _loc6_ * 100;
               _loc15_ = true;
            }
            _loc6_++;
         }
         if(!_loc14_)
         {
            _loc6_ = 0;
            while(_loc6_ < param1.memberDamageOutput.length)
            {
               if(_loc9_[_loc6_] == 2)
               {
                  _loc2_ = Global.g_ResourcesManager.getResForDisObj("NSJ_Reward_GeiLi") as Sprite;
                  m_geiliPanel.addChild(_loc2_);
                  _loc2_.width = 420;
                  _loc2_.height = 285;
                  _loc2_.x = 350;
                  _loc2_.y = 75 + _loc6_ * 100;
                  _loc14_ = true;
               }
               _loc6_++;
            }
         }
         if(!_loc15_)
         {
            _loc6_ = 0;
            while(_loc6_ < param1.memberDamageOutput.length)
            {
               if(_loc13_[_loc6_] == 2 && _loc9_[_loc6_] < 2)
               {
                  _loc10_ = Global.g_ResourcesManager.getResForDisObj("NSJ_Reward_JiangYou") as Sprite;
                  m_geiliPanel.addChild(_loc10_);
                  _loc10_.width = 252;
                  _loc10_.height = 171;
                  _loc10_.x = 350;
                  _loc10_.y = 75 + _loc6_ * 100;
                  _loc15_ = true;
               }
               _loc6_++;
            }
         }
         _loc6_ = 1;
         while(_loc6_ <= 4)
         {
            _loc16_ = m_main["f_head" + _loc6_];
            _loc16_.stop();
            _loc16_.visible = false;
            _loc6_++;
         }
         _loc6_ = 1;
         while(_loc6_ <= param1.memberDamageOutput.length)
         {
            _loc16_ = m_main["f_head" + _loc6_];
            _loc16_.visible = true;
            if(param1.memberDamageOutput[_loc6_ - 1]["bossDamage"] == _loc3_)
            {
               AnimationUtils.setNumToSprite(m_rewardData.memberDamageOutput[_loc6_ - 1]["bossDamage"],_loc16_["mc"]["f_sprBossHurt"],"NSJ_Reward_TeamNum",12,false);
            }
            else
            {
               while(_loc16_["mc"]["f_sprBossHurt"].numChildren)
               {
                  _loc16_["mc"]["f_sprBossHurt"].removeChildAt(0);
               }
               _loc11_ = new TextField();
               _loc11_.mouseEnabled = false;
               _loc11_.textColor = 16777215;
               _loc11_.text = m_rewardData.memberDamageOutput[_loc6_ - 1]["bossDamage"];
               _loc16_["mc"]["f_sprBossHurt"].addChild(_loc11_);
            }
            if(param1.memberDamageOutput[_loc6_ - 1]["monsterDamage"] == _loc17_)
            {
               AnimationUtils.setNumToSprite(m_rewardData.memberDamageOutput[_loc6_ - 1]["monsterDamage"],_loc16_["mc"]["f_sprMonsterHurt"],"NSJ_Reward_TeamNum",12,false);
            }
            else
            {
               while(_loc16_["mc"]["f_sprMonsterHurt"].numChildren)
               {
                  _loc16_["mc"]["f_sprMonsterHurt"].removeChildAt(0);
               }
               _loc11_ = new TextField();
               _loc11_.mouseEnabled = false;
               _loc11_.textColor = 16777215;
               _loc11_.text = m_rewardData.memberDamageOutput[_loc6_ - 1]["monsterDamage"];
               _loc16_["mc"]["f_sprMonsterHurt"].addChild(_loc11_);
            }
            if(param1.memberDamageOutput[_loc6_ - 1]["hitnum"] == _loc5_)
            {
               AnimationUtils.setNumToSprite(m_rewardData.memberDamageOutput[_loc6_ - 1]["hitnum"],_loc16_["mc"]["f_sprMaxHitNum"],"NSJ_Reward_TeamNum",12,false);
            }
            else
            {
               while(_loc16_["mc"]["f_sprMaxHitNum"].numChildren)
               {
                  _loc16_["mc"]["f_sprMaxHitNum"].removeChildAt(0);
               }
               _loc11_ = new TextField();
               _loc11_.mouseEnabled = false;
               _loc11_.textColor = 16777215;
               _loc11_.text = m_rewardData.memberDamageOutput[_loc6_ - 1]["hitnum"];
               _loc16_["mc"]["f_sprMaxHitNum"].addChild(_loc11_);
            }
            _loc4_ = EvaluateAndRewardControl.getInstance().m_teamProDataMap[m_rewardData.memberDamageOutput[_loc6_ - 1]["playerId"]];
            TextField(_loc16_["f_head"]["f_name"]).text = _loc4_.name;
            _loc6_++;
         }
      }
      
      public function setUseGold(param1:int) : void
      {
         m_main["f_btnGroup"]["f_txtLeaveFreeTime"].visible = false;
         showReselectButton(true);
         m_main["f_btnGroup"]["f_btnReselect"].upState.getChildAt(0)["f_payMoney"].text = "花费:" + String(param1) + "元宝";
         m_main["f_btnGroup"]["f_btnReselect"].overState.getChildAt(0)["f_payMoney"].text = "花费:" + String(param1) + "元宝";
         m_main["f_btnGroup"]["f_btnReselect"].downState.getChildAt(0)["f_payMoney"].text = "花费:" + String(param1) + "元宝";
      }
      
      public function destroy() : void
      {
         while(numChildren)
         {
            removeChildAt(0);
         }
      }
   }
}

