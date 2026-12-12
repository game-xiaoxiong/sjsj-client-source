package func.sportGameThird.ui
{
   import flash.display.DisplayObjectContainer;
   import func.sportGameThird.ui.subPage.SportGameBuy;
   import func.sportGameThird.ui.subPage.SportGameSubExchange;
   import func.sportGameThird.ui.subPage.SportGameSubNation;
   import func.sportGameThird.ui.subPage.SportGameSubPassTittle;
   import func.sportGameThird.ui.subPage.SportGameSubProgress;
   import func.sportGameThird.ui.subPage.SportGameSubRegister;
   import func.sportGameThird.ui.subPage.SportGameSubReward;
   import func.sportGameThird.ui.subPage.SportGameSubSelf;
   import func.sportGameThird.ui.subPage.SportGameSubSoulStar;
   import ui.commonComponent.CommonAnnounceTabPageSelfLoad;
   import ui.commonComponent.CommonSubUI;
   import wx.core.UIComponent;
   
   public class SportGameAnnonceContainer extends CommonAnnounceTabPageSelfLoad
   {
      
      public function SportGameAnnonceContainer(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_createSubPage(param1:int) : CommonSubUI
      {
         switch(param1 - 1)
         {
            case 0:
               return new SportGameSubRegister(null,m_parentPanel,param1);
            case 1:
               return new SportGameSubProgress(null,m_parentPanel,param1);
            case 2:
               return new SportGameSubSelf(null,m_parentPanel,param1);
            case 3:
               return new SportGameBuy(null,m_parentPanel,param1);
            case 4:
               return new SportGameSubNation(null,m_parentPanel,param1);
            case 5:
               return new SportGameSubExchange(null,m_parentPanel,param1);
            case 6:
               return new SportGameSubReward(null,m_parentPanel,param1);
            case 7:
               return new SportGameSubSoulStar(null,m_parentPanel,param1);
            case 8:
               return new SportGameSubPassTittle(null,m_parentPanel,param1);
            default:
               return null;
         }
      }
   }
}

