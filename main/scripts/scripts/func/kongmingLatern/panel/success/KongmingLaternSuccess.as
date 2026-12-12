package func.kongmingLatern.panel.success
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kongmingLatern.KongmingLaternControl;
   import func.kongmingLatern.data.KongmingAllData;
   import func.kongmingLatern.data.KongmingWishData;
   import func.kongmingLatern.protocal.KongmingSend;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.WindowPage;
   import utils.CommonUtils;
   
   public class KongmingLaternSuccess extends WindowPage
   {
      
      private var m_rewardItems:Array;
      
      private var m_btnContinue:F_button;
      
      private var m_txtFireCount:F_label;
      
      public function KongmingLaternSuccess(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override protected function initName() : void
      {
         var _loc1_:int = 0;
         m_rewardItems = [];
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_rewardItems.push(new F_absGrid(_loc1_,m_content["fla_mcItem" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_btnContinue = new F_button(m_content["fla_btnContinue"] as SimpleButton);
         m_txtFireCount = new F_label(m_content["fla_txtFireCount"] as TextField);
      }
      
      private function onContinue(param1:MouseEvent) : void
      {
         var _loc2_:KongmingAllData = KongmingLaternControl.getInstance().allData;
         var _loc3_:KongmingWishData = KongmingLaternControl.getInstance().getWishDataById(_loc2_.realActWishId);
         if(!CommonUtils.checkBagEnoughWithId(_loc3_.itemList))
         {
            return;
         }
         KongmingSend.getReward();
      }
      
      override public function addInit() : void
      {
         m_btnContinue.addEventListener("click",onContinue);
      }
      
      override public function removeInit() : void
      {
         m_btnContinue.removeEventListener("click",onContinue);
      }
      
      override public function refresh(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc7_:F_absGrid = null;
         var _loc6_:PropBaseData = null;
         var _loc3_:Array = null;
         var _loc2_:KongmingAllData = KongmingLaternControl.getInstance().allData;
         m_txtFireCount.text = "剩余许愿牌：" + _loc2_.fireCount;
         var _loc4_:KongmingWishData = KongmingLaternControl.getInstance().getWishDataById(_loc2_.realActWishId);
         _loc5_ = 0;
         while(_loc5_ < m_rewardItems.length)
         {
            _loc7_ = m_rewardItems[_loc5_];
            _loc6_ = null;
            if(_loc4_)
            {
               _loc3_ = _loc4_.itemList[_loc5_];
               if(_loc3_)
               {
                  _loc6_ = GameData.g_propList.getProp(_loc3_[0]);
                  _loc6_.curHeapNum = _loc3_[1];
               }
            }
            _loc7_.addOrUpdateIcon(_loc6_);
            _loc5_++;
         }
      }
   }
}

