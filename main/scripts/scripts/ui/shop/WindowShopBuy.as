package ui.shop
{
   import cfg.Global;
   import cfg.staticCFG;
   import common.php_interface.PayJs;
   import control.HintTextControl;
   import control.KeyControl;
   import control.MoneyControl;
   import control.data.DataBackpackControl;
   import control.data.DataBackpackMrg;
   import control.mall.MallData;
   import control.practiceTower.PracticeTowerControl;
   import control.prompt.PromptWindowControl;
   import data.ButtonLogCfg;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import func.fashionRoom.FashionDataControl;
   import net.protocol.goods.Send;
   import net.protocol.lucckmger.LuckMgerSend;
   import net.protocol.mall.MallSend;
   import ui.base.LimitNumberInput;
   import ui.base.XyTextButton;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import utils.SWFUtils;
   
   public final class WindowShopBuy extends F_window
   {
      
      private var m_textTitle:F_label;
      
      private var m_input:LimitNumberInput;
      
      private var m_money:F_label;
      
      private var m_moneyText:F_label;
      
      private var m_okButton:F_button;
      
      private var m_cancelButton:F_button;
      
      private var m_addOneButton:F_button;
      
      private var m_minusOneButton:F_button;
      
      private var m_prop:PropBaseData;
      
      private var m_sum:int;
      
      private var m_shopId:int;
      
      private var m_npcId:int;
      
      private var m_limit:int;
      
      private var m_isMall:Boolean;
      
      private var m_mallData:MallData;
      
      private var m_buyLimit:MovieClip;
      
      private var m_buyUnLimit:MovieClip;
      
      private var m_sellType:int;
      
      private var m_mcMonyTypeHolder:MovieClip;
      
      private var m_btnBuyAndUse:F_button;
      
      private var m_textTip:F_label;
      
      public function WindowShopBuy()
      {
         this.m_mainView = Global.g_ResourcesManager.getResForDisObj("NewInterface_WindowShopBuy_mc") as MovieClip;
         this.hasMask = true;
         this.layer = 9;
         super();
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         m_textTitle = new F_label(m_mainView["fla_textTitle"] as TextField);
         m_minusOneButton = new F_button(m_mainView["fla_btnMinus"] as SimpleButton);
         m_addOneButton = new F_button(m_mainView["fla_btnAdd"] as SimpleButton);
         var _loc1_:TextField = m_mainView["fla_textItemNum"] as TextField;
         m_mcMonyTypeHolder = m_mainView["fla_mcMonyTypeHolder"] as MovieClip;
         m_mcMonyTypeHolder.gotoAndStop(1);
         m_textTip = new F_label(m_mainView["fla_textTip"] as TextField);
         m_moneyText = new F_label(m_mainView["fla_textMoneyType"] as TextField);
         m_money = new F_label(m_mainView["fla_textMoney"] as TextField);
         m_buyLimit = m_mainView["fla_mcBuyLimit"] as MovieClip;
         m_buyUnLimit = m_mainView["fla_mcBuyUnLimit"] as MovieClip;
         m_buyLimit.visible = false;
         m_okButton = new F_button(m_mainView["fla_btnBuy"] as SimpleButton);
         m_btnBuyAndUse = new F_button(m_mainView["fla_btnBuyAndUse"] as SimpleButton);
         m_cancelButton = new F_button(m_mainView["fla_btnCancel"] as SimpleButton);
         this.m_textTitle.text = "购买物品";
         this.m_input = new LimitNumberInput();
         this.m_input.textAlign = "center";
         this.m_input.fontColor = 16776960;
         this.m_input.fontSize = 20;
         this.m_input.filters = [new GlowFilter(0,1)];
         this.m_input.setActualSize(_loc1_.width,_loc1_.height);
         this.m_input.addEventListener("change",this.onInputChangeHandler);
         SWFUtils.replaceDisplayObject(_loc1_,m_input);
         this.m_addOneButton.addEventListener("click",this.onNumberButtonClick);
         this.m_minusOneButton.addEventListener("click",this.onNumberButtonClick);
         addAllListener();
      }
      
      private function addAllListener() : void
      {
         Global.g_LocalEvents.addEventListener("STORY_SWITCH_MAP",onSwitchMap);
         m_okButton.addEventListener("click",this.onButtonClickHandler);
         m_btnBuyAndUse.addEventListener("click",this.onButtonClickHandler);
         m_cancelButton.addEventListener("click",this.onButtonClickHandler);
         KeyControl.addKeyDownListener(onKeyDown);
      }
      
      private function removeAllListener() : void
      {
         Global.g_LocalEvents.removeEventListener("STORY_SWITCH_MAP",onSwitchMap);
         m_okButton.removeEventListener("click",this.onButtonClickHandler);
         m_btnBuyAndUse.removeEventListener("click",this.onButtonClickHandler);
         m_cancelButton.removeEventListener("click",this.onButtonClickHandler);
         KeyControl.removeKeyDownListener(onKeyDown);
      }
      
      public function onSwitchMap(param1:MouseEvent) : void
      {
         if(staticCFG.currentFightArea == 0)
         {
            hide();
         }
      }
      
      override public function hide() : void
      {
         super.hide();
         removeAllListener();
      }
      
      override public function show() : void
      {
         super.show();
         m_sellType = 0;
         m_btnBuyAndUse.visible = false;
         m_okButton.visible = true;
         addAllListener();
      }
      
      public function showBuyAndUse() : void
      {
         super.show();
         m_sellType = 1;
         m_btnBuyAndUse.visible = true;
         m_okButton.visible = false;
         addAllListener();
      }
      
      public function setLimitTimes(param1:Boolean, param2:uint = 0) : void
      {
         var _loc3_:F_label = null;
         if(param1)
         {
            m_limit = param2;
            m_buyUnLimit.visible = false;
            m_buyLimit.visible = true;
            _loc3_ = new F_label(m_buyLimit["fla_textBuyTimes"]) as F_label;
            _loc3_.text = "剩余购买次数：" + String(param2);
         }
         else
         {
            m_limit = -1;
            m_buyUnLimit.visible = true;
            m_buyLimit.visible = false;
         }
      }
      
      private function getOneButton(param1:String, param2:Number, param3:Number, param4:Number, param5:Number) : XyTextButton
      {
         var _loc6_:XyTextButton = new XyTextButton();
         _loc6_.labelText = param1;
         _loc6_.fontSize = 12;
         _loc6_.setActualSize(param2,param3);
         _loc6_.move(param4,param5);
         _loc6_.addEventListener("click",this.onButtonClickHandler);
         addElement(_loc6_);
         return _loc6_;
      }
      
      private function onNumberButtonClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(this.m_input.text);
         switch(param1.target)
         {
            case this.m_addOneButton:
               _loc2_ += 1;
               break;
            case this.m_minusOneButton:
               _loc2_--;
         }
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         if(m_limit > -1 && _loc2_ > m_limit)
         {
            _loc2_ = m_limit;
         }
         this.m_input.setTextWithDispatch(String(_loc2_));
      }
      
      private function onKeyDown(param1:int) : void
      {
         if(m_sellType == 0)
         {
            return;
         }
         switch(param1 - 90)
         {
            case 0:
               this.m_btnBuyAndUse.dispatchEvent(new MouseEvent("click"));
         }
      }
      
      private function onButtonClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:AbsPromptMsgWithMoney = null;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         if(this.m_isMall && this.m_mallData)
         {
            _loc7_ = int(this.m_mallData.sellState);
            _loc5_ = int(this.m_mallData.price);
         }
         else
         {
            _loc7_ = int(this.m_prop.SellState);
            _loc5_ = int(this.m_prop.price);
         }
         switch(_loc7_)
         {
            case 0:
            case 1:
               _loc4_ = int(MoneyControl.getInstance().sycee);
               _loc6_ = 18;
               break;
            case 2:
               _loc4_ = int(MoneyControl.getInstance().store);
               _loc6_ = 19;
               break;
            case 3:
               _loc4_ = int(MoneyControl.getInstance().gold);
               _loc6_ = 16;
               break;
            case 4:
               _loc4_ = int(MoneyControl.getInstance().stamp);
               _loc6_ = 17;
               break;
            case 5:
               _loc4_ = int(DataBackpackMrg.getItemNum(16003));
               break;
            case 6:
               _loc4_ = int(DataBackpackMrg.getItemNum(16004));
               break;
            case 9:
               _loc4_ = int(MoneyControl.getInstance().catCoin);
               break;
            case 10:
               _loc4_ = int(MoneyControl.getInstance().tael);
               _loc6_ = 20;
         }
         if(param1.target == this.m_okButton || param1.target == this.m_btnBuyAndUse)
         {
            if(param1.target == this.m_btnBuyAndUse && m_limit == 0)
            {
               PromptControl.getInstance().autoDestroyText("今日购买次数已用完，请明天再买吧！");
               return;
            }
            if(this.m_mallData && this.m_isMall && this.m_mallData.specialRule == 1)
            {
               _loc8_ = 1;
            }
            else
            {
               _loc8_ = int(this.m_input.text);
            }
            if(_loc8_ > 0)
            {
               if(_loc7_ <= 4 || _loc7_ == 9 || _loc7_ == 10)
               {
                  if(this.m_sum > _loc4_)
                  {
                     if(_loc6_ != 19)
                     {
                        if(_loc6_ == 16)
                        {
                           HintTextControl.getInstance().showMsgById(903,goCharge);
                        }
                        else if(_loc6_ == 18)
                        {
                           HintTextControl.getInstance().showMsgById(907,PracticeTowerControl.getInstance().onOpenConquer);
                        }
                        else if(_loc6_ == 20)
                        {
                           HintTextControl.getInstance().showMsgById(909);
                        }
                        else
                        {
                           HintTextControl.getInstance().showMsgById(910);
                        }
                     }
                     else
                     {
                        _loc6_ = 18;
                        _loc3_ = new PromptShopBuyMsg(this.m_sum,_loc8_,this.m_prop,this.m_shopId,this.m_npcId,_loc6_,this.m_isMall,this.m_mallData);
                        PromptWindowControl.getInstance().prompt(_loc3_);
                        windowClose();
                     }
                     return;
                  }
               }
               else if(this.m_sum > _loc4_)
               {
                  HintTextControl.getInstance().showMsgById(905);
                  return;
               }
               if(m_prop.ItemKind1 != 1)
               {
                  if(m_prop.ItemKind1 == 29)
                  {
                     PromptControl.getInstance().autoDestroyText("购买得到的物品请在个性系统查看！");
                  }
                  else
                  {
                     if(!DataBackpackControl.getInstance().validateCanPutBySubTypeAndCount(this.m_prop.itemId,_loc8_))
                     {
                        HintTextControl.getInstance().showMsgById(804);
                        return;
                     }
                     if(m_prop.ItemKind1 != 16 && m_prop.itemId != 18080)
                     {
                        if(m_prop.ItemKind1 == 26)
                        {
                           PromptControl.getInstance().autoDestroyText("购买得到的皮肤请在个性系统查看！");
                        }
                        else
                        {
                           PromptControl.getInstance().autoDestroyText("购买得到的物品/礼包请在背包中查看！");
                        }
                     }
                     else
                     {
                        PromptControl.getInstance().autoDestroyText("购买得到的物品请在活动界面中查看！");
                     }
                  }
               }
               else
               {
                  if(FashionDataControl.getInstance().getEmptyStationCount() < _loc8_)
                  {
                     HintTextControl.getInstance().showMsgById(805);
                     return;
                  }
                  if(FashionDataControl.getInstance().checkHasItem(this.m_mallData.prop.itemId))
                  {
                     PromptControl.getInstance().autoDestroyText("你已经拥有时装:" + this.m_mallData.prop.name + "，无需再次购买");
                     return;
                  }
                  PromptControl.getInstance().autoDestroyText("购买得到的时装请在装扮屋中查看！");
               }
               if(this.m_prop.type == 7)
               {
                  _loc2_ = 2;
               }
               else
               {
                  _loc2_ = int(this.m_prop.type);
               }
               if(this.m_isMall == false)
               {
                  Send.sendBuy(this.m_shopId,this.m_prop.itemId,_loc8_,this.m_npcId,_loc6_);
               }
               else if(param1.target == this.m_btnBuyAndUse)
               {
                  MallSend.buyItemAndUse(0,this.m_mallData.index,_loc8_);
               }
               else if(this.m_mallData.specialRule == 2)
               {
                  PromptControl.getInstance().debugText("发送购买GP打折物品协议！！");
                  MallSend.buyGPRecountItem(this.m_mallData.index,_loc8_);
               }
               else if(this.m_mallData.specialRule == 1)
               {
                  PromptControl.getInstance().autoDestroyText("村民传家宝不能从这里购买！");
               }
               else if(this.m_mallData.specialRule == 4)
               {
                  PromptControl.getInstance().debugText("管家");
                  LuckMgerSend.requestBuy(this.m_mallData.index,_loc8_);
               }
               else
               {
                  MallSend.buyItem(0,this.m_mallData.index,_loc8_);
               }
            }
         }
         this.windowClose();
      }
      
      private function goCharge() : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.Charge_LackOfGold]));
         PayJs.ShowPayView();
      }
      
      override public function setFocus(param1:Boolean) : void
      {
         super.setFocus(param1);
         this.m_input.setFocus(param1);
         this.m_input.setSelection(this.m_input.text.length,this.m_input.text.length);
      }
      
      private function onInputChangeHandler(param1:Event) : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         if(this.m_prop == null)
         {
            return;
         }
         if(this.m_isMall && this.m_mallData)
         {
            _loc4_ = int(this.m_mallData.sellState);
            _loc3_ = int(this.m_mallData.price);
         }
         else
         {
            _loc4_ = int(this.m_prop.SellState);
            _loc3_ = int(this.m_prop.price);
         }
         switch(_loc4_)
         {
            case 0:
            case 1:
               _loc2_ = int(MoneyControl.getInstance().sycee);
               break;
            case 2:
               _loc2_ = int(MoneyControl.getInstance().store);
               break;
            case 3:
               _loc2_ = int(MoneyControl.getInstance().gold);
               break;
            case 4:
               _loc2_ = int(MoneyControl.getInstance().stamp);
               break;
            case 5:
               _loc2_ = int(DataBackpackMrg.getItemNum(16003));
               break;
            case 6:
               _loc2_ = int(DataBackpackMrg.getItemNum(16004));
               break;
            case 9:
               _loc2_ = int(MoneyControl.getInstance().catCoin);
               break;
            case 10:
               _loc2_ = int(MoneyControl.getInstance().tael);
         }
         this.m_sum = _loc3_ * int(this.m_input.text);
         if(this.m_sum > _loc2_)
         {
            this.m_money.htmlText = "<font color=\'#FF0000\'>" + this.m_sum + "</font>";
         }
         else
         {
            this.m_money.htmlText = "<font color=\'#000000\'>" + this.m_sum + "</font>";
         }
      }
      
      private function updateView() : void
      {
         var _loc1_:int = 0;
         var _loc4_:Array = null;
         var _loc2_:PropBaseData = null;
         _loc4_ = null;
         _loc2_ = null;
         _loc4_ = null;
         _loc2_ = null;
         if(m_isMall == true && m_mallData)
         {
            _loc1_ = int(m_mallData.sellState);
         }
         else
         {
            _loc1_ = int(m_prop.SellState);
         }
         var _loc3_:String = "";
         if(m_isMall == true && m_mallData)
         {
            this.m_textTip.visible = true;
            if(m_mallData.specialRule == 2)
            {
               this.m_textTip.text = "剩余GP天数" + GameData.me.vipDays;
            }
            else if(m_mallData.prop.itemId == 18080)
            {
               this.m_textTip.text = "购买一个元灵礼包，可获得20个元灵";
            }
            else if(m_mallData.specialRule == 7)
            {
               _loc4_ = m_mallData.presentList;
               _loc2_ = GameData.g_propList.getProp(_loc4_[0]);
               _loc3_ = _loc2_.name + "*" + _loc4_[1];
               if(_loc4_[3])
               {
                  _loc3_ += "、";
                  _loc2_ = GameData.g_propList.getProp(_loc4_[2]);
                  _loc3_ += _loc2_.name + "*" + _loc4_[3];
               }
               m_textTip.text = "购买会赠送:" + _loc3_;
            }
            else if(m_mallData.specialRule == 8)
            {
               _loc4_ = m_mallData.consumeList;
               _loc2_ = GameData.g_propList.getProp(_loc4_[0]);
               _loc3_ = _loc2_.name + "*" + _loc4_[1];
               if(_loc4_[3])
               {
                  _loc3_ += "、";
                  _loc2_ = GameData.g_propList.getProp(_loc4_[2]);
                  _loc3_ += _loc2_.name + "*" + _loc4_[3];
               }
               m_textTip.text = "购买会消耗:" + _loc3_;
            }
            else if(m_mallData.specialRule == 11)
            {
               _loc4_ = m_mallData.mallQuan;
               _loc2_ = GameData.g_propList.getProp(_loc4_[0]);
               _loc3_ = "背包存在[" + _loc2_.name + "]时会自动使用抵扣\n最多抵扣" + _loc4_[2] + "次";
               m_textTip.text = _loc3_;
               m_textTip.y = m_okButton.y - 29;
            }
            else
            {
               this.m_textTip.visible = false;
            }
            if(_loc1_ == 1)
            {
               this.m_moneyText.text = "共需要：";
               m_mcMonyTypeHolder.gotoAndStop(1);
            }
            else if(_loc1_ == 2)
            {
               this.m_moneyText.text = "共需要：";
               m_mcMonyTypeHolder.gotoAndStop(2);
            }
            else if(_loc1_ == 3)
            {
               this.m_moneyText.text = "共需要：";
               m_mcMonyTypeHolder.gotoAndStop(3);
            }
            else if(_loc1_ == 4)
            {
               this.m_moneyText.text = "共需要：";
               m_mcMonyTypeHolder.gotoAndStop(4);
            }
            else if(_loc1_ == 5)
            {
               this.m_moneyText.text = "共需要20级牌子：";
            }
            else if(_loc1_ == 6)
            {
               this.m_moneyText.text = "共需要30级牌子：";
            }
            else if(_loc1_ == 9)
            {
               this.m_moneyText.text = "共需要：";
               m_mcMonyTypeHolder.gotoAndStop(5);
            }
            else if(_loc1_ == 10)
            {
               this.m_moneyText.text = "共需要：";
               m_mcMonyTypeHolder.gotoAndStop(6);
            }
            return;
         }
         throw new Error("还存在不通过商城买东西的情况！");
      }
      
      public function updateBuyProp(param1:PropBaseData, param2:int, param3:int, param4:MallData = null, param5:Boolean = false, param6:int = 1) : void
      {
         if(!param1)
         {
            trace("购买的物品不存在");
            return;
         }
         this.m_prop = param1;
         this.m_shopId = param2;
         this.m_npcId = param3;
         this.m_isMall = param5;
         this.m_mallData = param4;
         if(m_limit > 0 && param1.maxHeapNum > m_limit)
         {
            m_input.limitMaxNum = m_limit;
         }
         else
         {
            this.m_input.limitMaxNum = param1.maxHeapNum;
         }
         this.m_input.setTextWithDispatch("" + param6);
         this.m_textTitle.text = "购买" + this.m_prop.name;
         var _loc7_:String = "";
         this.updateView();
      }
      
      override public function windowClose() : void
      {
         ShopControl.getInstance().closeBuyWindow();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.m_prop = null;
      }
      
      public function setBuyNum(param1:int) : void
      {
         if(m_input)
         {
            this.m_input.setTextWithDispatch("" + param1);
         }
      }
   }
}

