package control.mouse.icon
{
   import control.mouse.IMIMoveClick;
   import control.tip.ITipControl;
   import data.AbsIconData;
   
   public class IconTrade extends AbsIconMove implements IMIMoveClick
   {
      
      public function IconTrade(param1:AbsIconData, param2:ITipControl)
      {
         super(param1,param2);
      }
      
      override public function set moveable(param1:Boolean) : void
      {
         m_moveable = param1;
      }
   }
}

