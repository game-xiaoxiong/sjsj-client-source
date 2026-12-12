package control.mouse.icon
{
   import Loading.LoadingConf;
   import cfg.constCFG;
   import control.mouse.IMIMoveDoubleClick;
   import control.tip.ITipControl;
   import data.AbsIconData;
   import data.propData.PropBaseData;
   import signal.SignalManager;
   import signal.SignalMsg;
   
   public class IconPackage extends AbsIconMove implements IMIMoveDoubleClick
   {
      
      public function IconPackage(param1:AbsIconData, param2:ITipControl)
      {
         super(param1,param2);
         doubleClickEnabled = !LoadingConf.g_isMobile;
      }
      
      public function doubleClickUse() : void
      {
         if(m_parentType == constCFG.ID_FASHION)
         {
            SignalManager.getLoaclSignal(SignalMsg.Backpack_UseProp).dispatch(m_data as PropBaseData,constCFG.ID_FASHION);
         }
         else if(m_parentType == constCFG.ID_BACKPACK)
         {
            SignalManager.getLoaclSignal(SignalMsg.Backpack_UseProp).dispatch(m_data as PropBaseData,constCFG.ID_BACKPACK);
         }
      }
   }
}

