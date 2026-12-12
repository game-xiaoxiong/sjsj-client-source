package func.fishinginsongjiang.food
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import func.fishinginsongjiang.FishingInSongJiangControll;
   import net.protocol.fishinginsongjiang.FishingInSongJiangSend;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.CommonUtils;
   
   public class FoodTemptationItem
   {
      
      private var m_mcView:MovieClip;
      
      private var m_iIndex:int;
      
      private var m_vecItem:Vector.<ConsumptionItem>;
      
      private var m_btnExchange:SimpleButton;
      
      private var m_gridRewad:F_absGrid;
      
      private var m_iLimit:int;
      
      private var m_txtLimit:F_label;
      
      private var Limit:String;
      
      private var m_tip:F_itemTip;
      
      public function FoodTemptationItem(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initView();
      }
      
      private function initView() : void
      {
         var _loc1_:int = 0;
         m_btnExchange = m_mcView["fla_btnExchange"];
         m_gridRewad = new F_absGrid(1,m_mcView["fla_mcReward0"]);
         m_tip = new F_itemTip(m_btnExchange);
         m_tip.tipWidth = 100;
         m_vecItem = new Vector.<ConsumptionItem>();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            if(m_mcView.hasOwnProperty("fla_mcGridConsumption" + _loc1_))
            {
               m_vecItem.push(new ConsumptionItem(m_mcView["fla_mcGridConsumption" + _loc1_]));
            }
            _loc1_++;
         }
         m_txtLimit = new F_label(m_mcView["fla_txtLimit"]);
      }
      
      public function initListener(param1:int) : void
      {
         m_iIndex = param1;
         m_btnExchange.addEventListener("click",onExchange);
         Global.g_LocalEvents.addEventListener("updateActivityNum",updateNum);
         updateNum(null);
      }
      
      private function onExchange(param1:MouseEvent) : void
      {
         if(m_iLimit > 0)
         {
            if(!FishingInSongJiangControll.instance.isCanExchange(m_iLimit,m_iIndex))
            {
               PromptControl.getInstance().autoDestroyTextAtMousePosition("只能兑换" + m_iLimit + "次哦");
               return;
            }
         }
         if(!CommonUtils.checkBagEnoughWithNum(1,0))
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("背包格子不够，整理背包再来哦");
            return;
         }
         FishingInSongJiangSend.requestFoodExchange(m_iIndex);
      }
      
      public function updateNum(param1:Event = null) : void
      {
         var _loc5_:PropBaseData = null;
         var _loc4_:int = 0;
         m_iLimit = int(FishingInSongJiangControll.instance.getInfoByKeyAndIndex("CntLimit",m_iIndex));
         Limit = m_iLimit;
         var _loc6_:String = FishingInSongJiangControll.instance.getInfoByKeyAndIndex("RewardList",m_iIndex);
         var _loc7_:Array = _loc6_.split(/,/);
         if(_loc7_ && _loc7_.length >= 2)
         {
            _loc5_ = GameData.g_propList.getProp(int(_loc7_[0]));
            _loc5_.curHeapNum = int(_loc7_[1]);
            if(_loc7_.length >= 3)
            {
               _loc5_.soulBallQuality = Number(_loc7_[2]) * 100;
            }
            m_gridRewad.addOrUpdateIcon(_loc5_);
            m_mcView.visible = true;
         }
         else
         {
            m_mcView.visible = false;
         }
         var _loc2_:String = FishingInSongJiangControll.instance.getInfoByKeyAndIndex("Item2Del",m_iIndex);
         var _loc3_:Array = _loc2_.split(/;/);
         _loc4_ = 0;
         while(_loc4_ < 2)
         {
            if(_loc3_ && _loc3_.length > _loc4_)
            {
               m_vecItem[_loc4_].initData(_loc3_[_loc4_]);
            }
            _loc4_++;
         }
         var _loc9_:int = FishingInSongJiangControll.instance.getExchangeTimes(m_iIndex);
         m_btnExchange.enabled = true;
         for each(var _loc8_:ConsumptionItem in m_vecItem)
         {
            _loc8_.updateData();
            if(!_loc8_.isCan() || _loc9_ >= Limit)
            {
               m_btnExchange.enabled = false;
            }
         }
         m_txtLimit.htmlText = "限兑:" + _loc9_ + "/" + Limit;
         m_tip.tipContent = "限兑:" + _loc9_ + "/" + Limit;
      }
   }
}

