package func.chuochuowo.newChuoChuo.ui
{
   import control.data.DataBackpackControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.chuochuowo.newChuoChuo.ChuoChuoWoModule;
   import func.chuochuowo.newChuoChuo.data.ChuoChuoConfigData;
   import func.chuochuowo.newChuoChuo.data.ChuoChuoConfigDataItem;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   
   public class ItemGotAvatar
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_grid:F_absGrid;
      
      private var m_avatarNum:int = -1;
      
      private var m_prop:PropBaseData;
      
      private var m_itemtip:F_itemTip;
      
      private var couponList:Array;
      
      private var m_own:int;
      
      private var m_exchange:Boolean;
      
      private var m_exchangeCount:int;
      
      public function ItemGotAvatar(param1:MovieClip, param2:int, param3:int)
      {
         super();
         m_content = param1;
         m_itemtip = new F_itemTip(m_content);
         m_grid = new F_absGrid(param2,m_content["fla_topHolder"]);
         m_index = param2;
         m_prop = GameData.g_propList.getProp(param3);
         m_grid.addOrUpdateIcon(m_prop);
         m_content.buttonMode = true;
         m_content.addEventListener("click",onMouseClick);
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         m_grid.addOrUpdateIcon(m_prop);
         var _loc2_:int = ChuoChuoWoModule.getInstance().getExchangeId();
         m_exchange = false;
         m_exchangeCount = 0;
         m_index = 0;
         var _loc1_:ChuoChuoConfigDataItem = ChuoChuoConfigData.getInstance().getDataItem(_loc2_);
         if(_loc1_)
         {
            couponList = _loc1_.coupon;
            m_index = _loc1_.exchangeCondition.allowGroup[0];
         }
         if(couponList && couponList.length > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < couponList.length)
            {
               if(couponList[_loc3_][0] == m_prop.itemId)
               {
                  m_exchange = true;
                  m_exchangeCount = couponList[_loc3_][1];
                  break;
               }
               _loc3_++;
            }
         }
         m_own = DataBackpackControl.getInstance().getCountBySubType(m_prop.itemId);
         m_grid.setForceIconText(m_own.toString());
         m_content.filters = [];
         if(!m_exchange)
         {
            m_content.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         if(!m_exchange)
         {
            PromptControl.getInstance().autoDestroyText("当前奖励不能使用优惠券");
            return;
         }
         if(m_own == 0)
         {
            PromptControl.getInstance().autoDestroyText("背包没有优惠券");
            return;
         }
         if(ChuoChuoWoModule.getInstance().discountItem > 0)
         {
            PromptControl.getInstance().autoDestroyText("每次兑换只能用一张优惠券");
            return;
         }
         ChuoChuoWoModule.getInstance().setExchangeAvatar(m_index,m_prop.itemId);
      }
   }
}

