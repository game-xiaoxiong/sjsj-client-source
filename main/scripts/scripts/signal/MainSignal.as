package signal
{
   import control.HintTextControl;
   import control.data.DataBackpackControl;
   import control.mall.MallData;
   import control.map.MapInteractiveControl;
   import control.mouse.IMInteractive;
   import control.mouse.MouseControl;
   import data.propData.PropBaseData;
   import flash.events.MouseEvent;
   import func.fashionRoom.FashionDataControl;
   import net.protocol.mall.MallSend;
   import net.protocol.pk.Send;
   import ui.prompt.PromptControl;
   import ui.sceneMovie.NewDreamMovie;
   import ui.shop.ShopControl;
   
   public class MainSignal
   {
      
      private static var m_instance:MainSignal;
      
      public function MainSignal()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         initListener();
      }
      
      public static function getInstance() : MainSignal
      {
         if(!m_instance)
         {
            m_instance = new MainSignal();
         }
         return m_instance;
      }
      
      private function initListener() : void
      {
         SignalManager.getLoaclSignal(513).add(onShowMsgById);
         SignalManager.getLoaclSignal(514).add(onShowMsgByIdAndPar);
         SignalManager.getLoaclSignal(515).add(onShowMsgByIdArrWithProp);
         SignalManager.getLoaclSignal(1025).add(openShopBuyWindow);
         SignalManager.getLoaclSignal(1281).add(usePro);
         SignalManager.getLoaclSignal(1028).add(MallSend.sendMallLabelClick);
         SignalManager.getLoaclSignal(1026).add(MallSend.getRank);
         SignalManager.getLoaclSignal(1027).add(MallSend.sendOpenMall);
         SignalManager.getLoaclSignal(1283).add(onLog);
         SignalManager.getLoaclSignal(1284).add(onPrompt);
         SignalManager.getLoaclSignal(1313).add(backToNormalDrag);
         SignalManager.getLoaclSignal(1317).add(onMouseDown);
         SignalManager.getLoaclSignal(1318).add(onBackgroundDown);
         SignalManager.getLoaclSignal(1537).add(PkSendGenerals);
         SignalManager.getLoaclSignal(1541).add(startNewDreamMovie);
      }
      
      private function onBackgroundDown(param1:MouseEvent) : void
      {
         MapInteractiveControl.getInstance().onBackgroundDown(param1);
      }
      
      private function onMouseDown(param1:IMInteractive) : void
      {
         MouseControl.getInstance().onMouseDown(param1);
      }
      
      private function backToNormalDrag() : void
      {
         MouseControl.getInstance().backToNormalDrag();
      }
      
      private function onPrompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
      
      private function onLog(param1:String, param2:String) : void
      {
         trace(param1,param2);
      }
      
      private function usePro(param1:PropBaseData, param2:int = 1) : void
      {
         if(param2 == 1)
         {
            DataBackpackControl.getInstance().useProp(param1);
         }
         else if(param2 == 5)
         {
            FashionDataControl.getInstance().useProp(param1);
         }
      }
      
      private function onShowMsgById(param1:int) : void
      {
         HintTextControl.getInstance().showMsgById(param1);
      }
      
      private function onShowMsgByIdAndPar(param1:int, param2:Array) : void
      {
         HintTextControl.getInstance().showMsgByIdArg(param1,param2);
      }
      
      private function onShowMsgByIdArrWithProp(param1:int, param2:Array, param3:PropBaseData) : void
      {
         HintTextControl.getInstance().showMsgByIdArgWithProp(param1,param2,param3);
      }
      
      private function openShopBuyWindow(param1:PropBaseData, param2:int, param3:int, param4:MallData = null, param5:Boolean = false) : void
      {
         ShopControl.getInstance().openBuyWindow(param1,param2,0,param4,param5);
      }
      
      public function PkSendGenerals(param1:int, param2:int, param3:int) : void
      {
         Send.sendGenerals(param1,param2,param3);
      }
      
      public function startNewDreamMovie(param1:int) : void
      {
         NewDreamMovie.getInstance().start(param1);
      }
   }
}

