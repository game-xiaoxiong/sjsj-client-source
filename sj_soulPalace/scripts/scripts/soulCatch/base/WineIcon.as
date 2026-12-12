package soulCatch.base
{
   import control.data.DataBackpackMrg;
   import control.prompt.PromptWindowControl;
   import data.propData.NewPropDataList;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import module.ModuleManager;
   import module.StaticModule;
   import net.LearnSkillSend;
   import soulCatch.CatchControl;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import wx.component.ItemRenderer;
   
   public class WineIcon extends ItemRenderer
   {
      
      public static const Normal:int = 0;
      
      public static const Limit:int = 1;
      
      public static const Hot:int = 2;
      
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
      
      private var m_icon:F_absGrid;
      
      private var m_frameState:int;
      
      private var m_num:F_label;
      
      private var m_propData:PropBaseData;
      
      private var m_prob:String;
      
      private var m_itemNum:int;
      
      private var m_wineId:int;
      
      private var m_soulId:int;
      
      private var m_info:MovieClip;
      
      private var m_priceVal:int;
      
      private var m_sellState:int;
      
      private var m_canClick:Boolean;
      
      public function WineIcon(param1:MovieClip, param2:int, param3:int, param4:int, param5:int, param6:int)
      {
         this.m_info = param1;
         this.init();
         this.setprob(param2,param3,param4,param5,param6);
         super();
         this.mouseChildren = true;
      }
      
      public function buySpecial() : void
      {
         var _loc1_:String = "龙极酒为无价之宝\n只能通过获取活动道具兑换吧";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc1_,"神秘声音",PromptWindowControl.PROMPT_TYPE_OK);
         _loc2_.yesLabel = "我知道了";
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function init() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         this.m_icon = new F_absGrid(_loc1_,this.m_info);
         this.m_icon.addOrUpdateIcon(null);
         this.m_num = new F_label(this.m_info["fla_textOwn"]);
         this.m_icon.addEventListener(MouseEvent.CLICK,this.onCatchClickHandle);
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
         this.m_icon.addOrUpdateIcon(null);
         this.m_icon.addOrUpdateIcon(this.m_propData);
      }
      
      public function onBuyClickHandle(param1:Event) : void
      {
         ModuleManager.getInstance().openOrClosePanel("Mall");
      }
      
      public function onCatchClickHandle(param1:Event) : void
      {
         var _loc2_:int = 0;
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
         if(this.m_itemNum <= 0)
         {
            if(this.m_wineId == SPECIAL_WINE_ID)
            {
               this.buySpecial();
               return;
            }
            if(this.m_wineId == WINE_ID_GUANGYU)
            {
               _loc3_ = "龙极酒（关羽）为无价之宝\n只能通过收集8000羊皮卷兑换";
               _loc4_ = new PromptMsgCanCallBack(_loc3_,"神秘声音",PromptWindowControl.PROMPT_TYPE_OK);
               _loc4_.yesLabel = "我知道了";
               PromptWindowControl.getInstance().prompt(_loc4_);
               return;
            }
            if(this.m_wineId == WINE_ID_SUNJIAN)
            {
               _loc5_ = "龙极酒（孙坚）为无价之宝\n只能通过收集兑换";
               _loc6_ = new PromptMsgCanCallBack(_loc5_,"神秘声音",PromptWindowControl.PROMPT_TYPE_OK);
               _loc6_.yesLabel = "我知道了";
               PromptWindowControl.getInstance().prompt(_loc6_);
               return;
            }
            if(this.m_wineId == WINE_ID_ZHUGELIANG)
            {
               _loc7_ = "龙极酒（诸葛亮）为无价之宝\n只能通过点亮卧龙星象四象图领取";
               _loc8_ = new PromptMsgCanCallBack(_loc7_,"神秘声音",PromptWindowControl.PROMPT_TYPE_OK);
               _loc8_.yesLabel = "我知道了";
               PromptWindowControl.getInstance().prompt(_loc8_);
               return;
            }
            if(this.m_wineId == WINE_ID_LINGJU)
            {
               _loc9_ = "龙极酒（灵雎）为无价之宝\n只能通过活动兑换";
               _loc10_ = new PromptMsgCanCallBack(_loc9_,"神秘声音",PromptWindowControl.PROMPT_TYPE_OK);
               _loc6_.yesLabel = "我知道了";
               PromptWindowControl.getInstance().prompt(_loc6_);
               return;
            }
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
               _loc13_ = "龙极酒（黄龄）为无价之宝\n只能通过活动兑换";
               _loc14_ = new PromptMsgCanCallBack(_loc13_,"神秘声音",PromptWindowControl.PROMPT_TYPE_OK);
               _loc6_.yesLabel = "我知道了";
               PromptWindowControl.getInstance().prompt(_loc6_);
               return;
            }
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
            return;
         }
         --this.m_itemNum;
         this.sendCatchSoul();
      }
      
      public function sendCatchSoul() : void
      {
         LearnSkillSend.sendCatchSoul(this.m_soulId,this.m_wineId);
      }
      
      public function setprob(param1:int, param2:int, param3:int, param4:int, param5:int) : void
      {
         this.m_itemNum = DataBackpackMrg.getItemNum(param2);
         this.m_wineId = param2;
         this.m_priceVal = param4;
         this.m_soulId = param1;
         this.m_num.text = this.m_itemNum.toString();
         this.m_propData.itemId = param2;
         this.m_propData = NewPropDataList.g_propList.getProp(param2);
         this.m_sellState = param5;
      }
      
      public function setnum() : void
      {
         this.m_itemNum = DataBackpackMrg.getItemNum(this.m_wineId);
         this.m_num.text = this.m_itemNum.toString();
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
         this.m_icon.addOrUpdateIcon(null);
         this.m_icon.removeEventListener(MouseEvent.CLICK,this.onCatchClickHandle);
      }
   }
}

namespace namespace1 = "ui.prompt:IPromptControl";
