package func.riddleGame.ui
{
   import cfg.Global;
   import control.DelayManage;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import utils.CommonUtils;
   import utils.easing.TweenUtil;
   
   public class RiddleFarUI
   {
      
      private var m_content:MovieClip;
      
      private var m_canIsAdd:Boolean = false;
      
      private var m_farUiBmpArr1:Array = [];
      
      private var m_farUiBmpArr2:Array = [];
      
      public function RiddleFarUI(param1:MovieClip)
      {
         super();
         m_content = param1;
      }
      
      public function startRandAdd() : void
      {
         m_canIsAdd = true;
         addNext();
      }
      
      public function stopRandAdd() : void
      {
         m_canIsAdd = false;
      }
      
      private function addNext() : void
      {
         if(m_canIsAdd == false)
         {
            return;
         }
         var _loc4_:int = CommonUtils.getRandomInRange(1,2);
         var _loc3_:Bitmap = getBmp(_loc4_);
         _loc3_.x = 1000;
         var _loc1_:int = CommonUtils.getRandomInRange(1,2);
         var _loc5_:int = 10;
         switch(_loc1_ - 1)
         {
            case 0:
               _loc3_.y = 35;
               _loc3_.scaleX = 0.8;
               _loc3_.scaleY = 0.8;
               break;
            case 1:
               _loc3_.y = 55;
               _loc5_ *= 0.7;
         }
         m_content.addChild(_loc3_);
         TweenUtil.tweenTo(_loc3_,_loc5_,{
            "x":-20,
            "onComplete":onDispear
         });
         var _loc2_:int = CommonUtils.getRandomInRange(2500,5000);
         DelayManage.getInstance().doDelay(_loc2_,addNext);
      }
      
      private function getBmp(param1:int) : Bitmap
      {
         switch(param1 - 1)
         {
            case 0:
               if(m_farUiBmpArr1.length > 0)
               {
                  return m_farUiBmpArr1.pop() as Bitmap;
               }
               return new Bitmap(Global.g_ResourcesManager.getResForBitmap("Riddle_Flower1"));
            case 1:
               if(m_farUiBmpArr2.length > 0)
               {
                  return m_farUiBmpArr2.pop() as Bitmap;
               }
               return new Bitmap(Global.g_ResourcesManager.getResForBitmap("Riddle_Flower2"));
            default:
               return null;
         }
      }
      
      private function onDispear(param1:*) : void
      {
         if(param1 is Bitmap && m_content.contains(param1))
         {
            m_content.removeChild(param1);
         }
      }
   }
}

