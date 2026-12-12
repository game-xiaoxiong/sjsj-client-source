package soulCatch.base
{
   import cfg.Global;
   import control.data.DataBackpackMrg;
   import control.load.ResetBitmap;
   import control.prompt.PromptWindowControl;
   import data.propData.NewPropDataList;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import module.StaticModule;
   import net.LearnSkillSend;
   import soulCatch.CatchControl;
   import soulCatch.CatchDataModel;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import wx.component.ItemRenderer;
   
   public class WineInfo extends ItemRenderer
   {
      
      public static const Normal:int = 0;
      
      public static const Limit:int = 1;
      
      public static const NewItem:int = 3;
      
      public static const Top:int = 4;
      
      public static const SPECIAL_WINE_ID:int = 22024;
      
      public static const WINE_ID_GUANGYU:int = 22025;
      
      public static const WINE_ID_SUNJIAN:int = 22042;
      
      public static const WINE_ID_ZHUGELIANG:int = 22082;
      
      public static const WINE_ID_LINGJU:int = 22123;
      
      public static const WINE_ID_LVBU:int = 22175;
      
      public static const WINE_ID_HUANGLING:int = 22380;
      
      public static const WINE_ID_LVMENG:int = 30291;
      
      public static const WINE_ID_XUCHU:int = 30451;
      
      protected var m_backGround:Bitmap;
      
      protected var m_selectEffect:Bitmap;
      
      private var m_moneyIcon:ResetBitmap;
      
      private var m_frameState:int;
      
      private var m_price:F_label;
      
      private var m_rate:F_label;
      
      private var m_buyBtn:F_button;
      
      private var m_propData:PropBaseData;
      
      private var m_prob:String;
      
      private var m_itemNum:int;
      
      private var m_wineId:int;
      
      private var m_name:String;
      
      private var m_priceVal:int;
      
      private var m_soulId:int;
      
      private var m_buy:MovieClip;
      
      private var m_sellState:int;
      
      private var m_canClick:Boolean;
      
      private var m_rawRate:int;
      
      public function WineInfo(param1:MovieClip, param2:int, param3:int, param4:int, param5:int, param6:int)
      {
         this.m_buy = param1;
         this.init();
         this.setprob(param2,param3,param4,param5,param6);
         super();
         this.mouseChildren = true;
      }
      
      private function init() : void
      {
         if(!this.m_buyBtn)
         {
            this.m_buyBtn = new F_button(this.m_buy["fla_btnBuy"]);
            this.m_price = new F_label(this.m_buy["fla_textPrice"]);
            this.m_rate = new F_label(this.m_buy["fla_textRate"]);
         }
         this.m_buyBtn.addEventListener(MouseEvent.CLICK,this.onBuyClickHandle);
         this.m_canClick = true;
         this.m_propData = new PropBaseData();
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         if(!this.m_propData)
         {
            return;
         }
      }
      
      public function onBuyClickHandle(param1:Event) : void
      {
         var _loc3_:String = null;
         var _loc4_:PromptMsgCanCallBack = null;
         var _loc5_:String = null;
         var _loc6_:PromptMsgCanCallBack = null;
         var _loc7_:String = null;
         var _loc8_:PromptMsgCanCallBack = null;
         var _loc9_:String = null;
         var _loc10_:PromptMsgCanCallBack = null;
         var _loc11_:String = null;
         var _loc12_:PromptMsgCanCallBack = null;
         var _loc13_:String = null;
         var _loc14_:PromptMsgCanCallBack = null;
         var _loc15_:String = null;
         var _loc16_:PromptMsgCanCallBack = null;
         var _loc17_:String = null;
         var _loc18_:PromptMsgCanCallBack = null;
         if(this.m_canClick == false)
         {
            StaticModule.promptControl.namespace1::autoDestroyText("等待服务器返回中");
            return;
         }
         Global.g_LocalEvents.dispatchEvent(new GameEvent(GameEvent.NEW_GUIDE_CATCH_SOUL));
         var _loc2_:int = int(DataBackpackMrg.getItemNum(this.m_wineId));
         if(_loc2_ > 0)
         {
            LearnSkillSend.sendCatchSoul(this.m_soulId,this.m_wineId);
         }
         else if(this.m_sellState <= 2)
         {
            LearnSkillSend.sendBuyWine(this.m_wineId,1);
         }
         else if(this.m_wineId == SPECIAL_WINE_ID)
         {
            this.buySpecial();
         }
         else if(this.m_wineId == WINE_ID_GUANGYU)
         {
            _loc3_ = "龙极酒（关羽）为无价之宝\n只能通过收集活动道具兑换";
            _loc4_ = new PromptMsgCanCallBack(_loc3_,"神秘声音",PromptWindowControl.PROMPT_TYPE_OK);
            _loc4_.yesLabel = "我知道了";
            PromptWindowControl.getInstance().prompt(_loc4_);
         }
         else if(this.m_wineId == WINE_ID_SUNJIAN)
         {
            _loc5_ = "龙极酒（孙坚）为无价之宝\n只能通过收集活动道具兑换";
            _loc6_ = new PromptMsgCanCallBack(_loc5_,"神秘声音",PromptWindowControl.PROMPT_TYPE_OK);
            _loc6_.yesLabel = "我知道了";
            PromptWindowControl.getInstance().prompt(_loc6_);
         }
         else if(this.m_wineId == WINE_ID_ZHUGELIANG)
         {
            _loc7_ = "龙极酒（诸葛亮）为无价之宝\n只能通过活动领取";
            _loc8_ = new PromptMsgCanCallBack(_loc7_,"神秘声音",PromptWindowControl.PROMPT_TYPE_OK);
            _loc8_.yesLabel = "我知道了";
            PromptWindowControl.getInstance().prompt(_loc8_);
         }
         else if(this.m_wineId == WINE_ID_LINGJU)
         {
            _loc9_ = "龙极酒（灵雎）为无价之宝\n只能通过活动领取";
            _loc10_ = new PromptMsgCanCallBack(_loc9_,"神秘声音",PromptWindowControl.PROMPT_TYPE_OK);
            _loc10_.yesLabel = "我知道了";
            PromptWindowControl.getInstance().prompt(_loc10_);
         }
         else
         {
            if(this.m_wineId == WINE_ID_LVBU)
            {
               _loc11_ = "镇魂酒（吕布）为无价之宝\n只能通过活动兑换";
               _loc12_ = new PromptMsgCanCallBack(_loc11_,"神秘声音",PromptWindowControl.PROMPT_TYPE_OK);
               _loc12_.yesLabel = "我知道了";
               PromptWindowControl.getInstance().prompt(_loc12_);
               return;
            }
            if(this.m_wineId == WINE_ID_HUANGLING)
            {
               _loc13_ = "龙极酒（黄龄）为无价之宝\n只能通过活动领取";
               _loc14_ = new PromptMsgCanCallBack(_loc13_,"神秘声音",PromptWindowControl.PROMPT_TYPE_OK);
               _loc14_.yesLabel = "我知道了";
               PromptWindowControl.getInstance().prompt(_loc14_);
            }
            else
            {
               if(this.m_wineId == WINE_ID_LVMENG)
               {
                  _loc15_ = "龙极酒（吕蒙）为无价之宝\n只能通过魔法祈愿活动获得";
                  _loc16_ = new PromptMsgCanCallBack(_loc15_,"神秘声音",PromptWindowControl.PROMPT_TYPE_OK);
                  _loc16_.yesLabel = "我知道了";
                  PromptWindowControl.getInstance().prompt(_loc16_);
                  return;
               }
               if(this.m_wineId == WINE_ID_XUCHU)
               {
                  _loc17_ = "龙极酒（许褚）为无价之宝\n只能通过活动兑换";
                  _loc18_ = new PromptMsgCanCallBack(_loc17_,"神秘声音",PromptWindowControl.PROMPT_TYPE_OK);
                  _loc18_.yesLabel = "我知道了";
                  PromptWindowControl.getInstance().prompt(_loc18_);
                  return;
               }
               CatchControl.getInstance().openWindowNoWine(this.m_priceVal,this.m_sellState,this.m_wineId);
            }
         }
      }
      
      public function buySpecial() : void
      {
         var _loc1_:String = "龙极酒为无价之宝\n收集活动道具兑换吧";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc1_,"神秘声音",PromptWindowControl.PROMPT_TYPE_OK);
         _loc2_.yesLabel = "我知道了";
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      public function onCatchClickHandle(param1:Event) : void
      {
         var _loc2_:int = 0;
         if(this.m_itemNum <= 0)
         {
            return;
         }
         --this.m_itemNum;
         LearnSkillSend.sendCatchSoul(this.m_soulId,this.m_wineId);
      }
      
      public function setprob(param1:int, param2:int, param3:int, param4:int, param5:int) : void
      {
         this.m_itemNum = DataBackpackMrg.getItemNum(param2);
         this.m_wineId = param2;
         this.m_soulId = param1;
         var _loc6_:int = CatchDataModel.getInstance().getcrate();
         this.m_rawRate = param3;
         var _loc7_:int = this.m_rawRate + _loc6_;
         if(_loc7_ > 100)
         {
            _loc7_ = 100;
         }
         this.m_rate.text = _loc7_.toString() + "%";
         this.m_priceVal = param4;
         if(this.m_wineId == SPECIAL_WINE_ID)
         {
            this.m_price.text = "????";
         }
         else if(this.m_wineId == WINE_ID_GUANGYU || this.m_wineId == WINE_ID_SUNJIAN || this.m_wineId == WINE_ID_ZHUGELIANG || this.m_wineId == WINE_ID_LINGJU || this.m_wineId == WINE_ID_LVBU || this.m_wineId == WINE_ID_HUANGLING || this.m_wineId == WINE_ID_LVMENG || this.m_wineId == WINE_ID_XUCHU)
         {
            this.m_price.text = "????";
         }
         else
         {
            this.m_price.text = param4.toString();
         }
         this.m_sellState = param5;
         this.m_propData.itemId = param2;
         this.m_propData = NewPropDataList.g_propList.getProp(param2);
         this.m_propData.price = param4;
         if(this.m_sellState <= 2)
         {
            this.m_buy["fla_textGold"].visible = false;
         }
         else
         {
            this.m_buy["fla_textGold"].visible = true;
         }
      }
      
      public function setRate(param1:int) : void
      {
         var _loc2_:int = this.m_rawRate + param1;
         if(_loc2_ > 100)
         {
            _loc2_ = 100;
         }
         this.m_rate.text = _loc2_.toString() + "%";
      }
      
      public function setEvent() : void
      {
         this.m_canClick = true;
      }
      
      public function removeEvent() : void
      {
         this.m_canClick = false;
      }
      
      override public function get data() : Object
      {
         return this.m_propData;
      }
      
      public function clear() : void
      {
         this.m_canClick = false;
         this.m_buyBtn.removeEventListener(MouseEvent.CLICK,this.onBuyClickHandle);
      }
   }
}

namespace namespace1 = "ui.prompt:IPromptControl";
