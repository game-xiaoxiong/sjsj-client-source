package func.rewardBubble
{
   import control.DelayManage;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.geom.Point;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.KingdomDataControl;
   
   public class RewardBubbleItem extends BitmapBubbleItem
   {
      
      private var m_itemId:int;
      
      private var m_delayMinSec:int;
      
      private var m_isShowText:Boolean;
      
      public function RewardBubbleItem(param1:int, param2:int, param3:Point, param4:int = 0, param5:Point = null, param6:Function = null, param7:int = 0, param8:Boolean = true)
      {
         var _loc10_:String = null;
         var _loc9_:Point = null;
         m_itemId = param1;
         m_isShowText = param8;
         m_delayMinSec = param7;
         var _loc11_:PropBaseData = GameData.g_propList.getProp(m_itemId);
         if(_loc11_)
         {
            _loc10_ = _loc11_.icon;
         }
         else
         {
            _loc10_ = "SJ_Common_ProxyIcon";
         }
         if(param5 == null)
         {
            _loc9_ = this.checkDesPosition(param1,param2);
         }
         else
         {
            _loc9_ = param5;
         }
         super(_loc10_,param2,param3,_loc9_,param4,param6);
      }
      
      private function checkDesPosition(param1:int, param2:int) : Point
      {
         var _loc3_:Point = null;
         switch(param1)
         {
            case 34:
               _loc3_ = new Point(630,546);
               KingdomDataControl.getInstance().addBubbleCount(34,param2);
               break;
            case 33:
               _loc3_ = new Point(725,546);
               KingdomDataControl.getInstance().addBubbleCount(33,param2);
               break;
            case 30048:
               _loc3_ = new Point(750,500);
               KingdomDataControl.getInstance().addBubbleCount(30048,param2);
               break;
            case 30076:
               _loc3_ = new Point(394,96);
               KingdomDataControl.getInstance().addBubbleCount(30048,param2);
               break;
            case 30077:
               _loc3_ = new Point(394,96);
               KingdomDataControl.getInstance().addBubbleCount(30048,param2);
               break;
            case 30078:
               _loc3_ = new Point(394,96);
               KingdomDataControl.getInstance().addBubbleCount(30048,param2);
               break;
            case 30079:
               _loc3_ = new Point(394,96);
               KingdomDataControl.getInstance().addBubbleCount(30048,param2);
               break;
            case 30089:
               _loc3_ = new Point(400,520);
               break;
            default:
               if(KingdomModule.getInstance().isOpen())
               {
                  _loc3_ = new Point(750,500);
               }
               else
               {
                  _loc3_ = new Point(555,519);
               }
         }
         return _loc3_;
      }
      
      override protected function onReachTarget() : void
      {
         var _loc1_:PropBaseData = null;
         if(this.m_itemCount > 0)
         {
            if(this.m_itemId == 34 || this.m_itemId == 33 || this.m_itemId == 30048)
            {
               KingdomDataControl.getInstance().addBubbleCount(this.m_itemId,-this.m_itemCount);
               this.m_itemCount = 0;
            }
            else
            {
               _loc1_ = GameData.g_propList.getProp(this.m_itemId);
               if(_loc1_ && m_isShowText)
               {
               }
               this.m_itemCount = 0;
            }
         }
         super.onReachTarget();
      }
      
      override public function start() : void
      {
         if(m_delayMinSec <= 0)
         {
            super.start();
         }
         else
         {
            DelayManage.getInstance().doDelay(m_delayMinSec,startDelay);
         }
      }
      
      private function startDelay() : void
      {
         super.start();
      }
   }
}

