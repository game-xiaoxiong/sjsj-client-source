package func.gpActivity._20140919
{
   import flash.display.MovieClip;
   import func.dongzhuoExchange.DongzhuoExchangeControl;
   import func.springGPReward.SpringGPRewardControl;
   import uiComponent.window.WindowPage;
   
   public class GPActivitySubPage extends WindowPage
   {
      
      public function GPActivitySubPage(param1:MovieClip, param2:int)
      {
         super(param1,param2);
      }
      
      override protected function initName() : void
      {
         switch(int(m_index) - 1)
         {
            case 0:
               SpringGPRewardControl.getInstance().initPanel(m_content);
               break;
            case 1:
               DongzhuoExchangeControl.getInstance().initPanel(m_content);
         }
      }
      
      override public function addInit() : void
      {
         switch(int(m_index) - 1)
         {
            case 0:
               SpringGPRewardControl.getInstance().setPanelPopup(true);
               break;
            case 1:
               DongzhuoExchangeControl.getInstance().setPanelPopup(true);
         }
      }
      
      override public function removeInit() : void
      {
         switch(int(m_index) - 1)
         {
            case 0:
               SpringGPRewardControl.getInstance().setPanelPopup(false);
               break;
            case 1:
               DongzhuoExchangeControl.getInstance().setPanelPopup(false);
         }
      }
      
      override public function switchToPage() : void
      {
         switch(int(m_index) - 1)
         {
            case 0:
               SpringGPRewardControl.getInstance().forceToUpdate();
               break;
            case 1:
               DongzhuoExchangeControl.getInstance().forceToUpdate();
         }
      }
   }
}

