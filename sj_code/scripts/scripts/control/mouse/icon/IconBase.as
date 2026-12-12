package control.mouse.icon
{
   import control.mouse.IMIMoveClick;
   import control.tip.ITipControl;
   import data.AbsIconData;
   
   public class IconBase extends AbsIconMove implements IMIMoveClick
   {
      
      public function IconBase(param1:AbsIconData, param2:ITipControl)
      {
         super(param1,param2);
      }
   }
}

