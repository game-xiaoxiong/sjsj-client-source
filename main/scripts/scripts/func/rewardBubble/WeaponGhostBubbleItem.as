package func.rewardBubble
{
   import control.DelayManage;
   import data.ActionData;
   import data.equip.IconActDataControl;
   import data.propData.WeaponGhostData;
   import flash.geom.Point;
   import ui.prompt.PromptControl;
   
   public class WeaponGhostBubbleItem extends BitmapBubbleItem
   {
      
      private var m_weaponGhost:WeaponGhostData;
      
      private var m_delayMinSec:int;
      
      public function WeaponGhostBubbleItem(param1:WeaponGhostData, param2:Point, param3:Point = null, param4:int = 0, param5:Function = null, param6:int = 0)
      {
         m_weaponGhost = param1;
         m_delayMinSec = param6;
         if(param3 == null)
         {
            param3 = this.checkDesPosition(param1);
         }
         var _loc7_:ActionData = IconActDataControl.getInstance().getIconAct(param1.actId);
         super(_loc7_.m_cName,1,param2,param3,param4,param5);
         this.resetSize(_loc7_.m_width,_loc7_.m_height);
      }
      
      private function checkDesPosition(param1:WeaponGhostData) : Point
      {
         return new Point(210,318);
      }
      
      override protected function onReachTarget() : void
      {
         if(m_itemCount > 0)
         {
            PromptControl.getInstance().autoDestroyText("获得【" + m_weaponGhost.name + "】x1");
            this.m_itemCount = 0;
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
            DelayManage.getInstance().doDelay(m_delayMinSec,super.start);
         }
      }
   }
}

