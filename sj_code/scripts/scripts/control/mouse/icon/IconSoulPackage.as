package control.mouse.icon
{
   import control.tip.ITipControl;
   import data.AbsIconData;
   import utils.ColorTool;
   
   public class IconSoulPackage extends IconPackage
   {
      
      private var m_canEquip:Boolean;
      
      public function IconSoulPackage(param1:AbsIconData, param2:ITipControl)
      {
         super(param1,param2);
      }
      
      public function get canEquip() : Boolean
      {
         return this.m_canEquip;
      }
      
      public function set canEquip(param1:Boolean) : void
      {
         this.m_canEquip = param1;
         if(!parent)
         {
            return;
         }
         if(this.m_canEquip)
         {
            parent.filters = [];
         }
         else
         {
            parent.filters = ColorTool.FILTER_RED_COLOR;
         }
      }
   }
}

