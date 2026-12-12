package func.ZhouYuActivity
{
   import animation.ITween;
   import cfg.Global;
   import flash.geom.Point;
   import func.dongzhuoExchange.data.DongzhuoExchangeData;
   import func.dongzhuoExchange.protocal.DongzhuoSend;
   import newFunc.dailyQuestioning.DailyQuestioningSend;
   import ui.adventure.AdventureMapContorl;
   
   public class ZhouYuActivityControl implements ITween
   {
      
      private static var m_instance:ZhouYuActivityControl;
      
      public static var BON_FIRE_AREA_WIDTH:int = 400;
      
      public static var BON_FIRE_AREA_HEIGHT:int = 250;
      
      public static var BON_FIRE_POINT:Point = new Point(3120,430);
      
      public var frameCount:int = 0;
      
      private var frameTime:int = 0;
      
      public var needWait:Boolean = true;
      
      public var arr:Array = [];
      
      private var m_panel:ZhouYuActivityPanel;
      
      public var _curPage:int = 0;
      
      private var m_sacrificePanel:ZhouYuSacrificePanel;
      
      private var m_injectPanel:ZhouYuInjectEnergyPanel;
      
      private var m_zhouyuCommitPanel:ZhouYuCommitPanel;
      
      public var shopList:Array = [];
      
      public var injectList:Array = [];
      
      public var shopIsUpper:Array = [];
      
      public var m_discountList:Array;
      
      private var m_discountPanel:ZhouYuActivityDiscount;
      
      private var m_zhouyuExchangePanel:ZhouYuExchangePanel;
      
      private var m_deltaTime:int = 0;
      
      public var weekData:Object;
      
      private var endTime:int = 0;
      
      public var freeSignCount:int;
      
      public var signCost:int;
      
      public var num:int;
      
      public var progress:int;
      
      public var time:int;
      
      public var leftCount:int;
      
      public var isGet:int;
      
      public var m_arr:Array;
      
      public var m_gotState:int;
      
      public function ZhouYuActivityControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         initCFG();
      }
      
      public static function getInstance() : ZhouYuActivityControl
      {
         if(!m_instance)
         {
            m_instance = new ZhouYuActivityControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new ZhouYuActivityPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
         }
         ZhouYuActivitySend.requestAllData();
         DailyQuestioningSend.requestBeastBagData();
         DongzhuoSend.requestData();
      }
      
      private function onSure() : void
      {
         AdventureMapContorl.getInstance().openToPass(180551);
      }
      
      public function update() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
      }
      
      public function closePanel() : void
      {
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.hide();
         }
      }
      
      public function showPage(param1:int) : void
      {
         _curPage = param1;
      }
      
      public function UpdateHero(param1:Boolean, param2:int, param3:Array) : void
      {
         if(param1)
         {
            m_panel.onOver(param2,param3);
         }
         else
         {
            m_panel.onOut();
         }
      }
      
      public function openSacrificePanel() : void
      {
         if(!m_sacrificePanel)
         {
            m_sacrificePanel = new ZhouYuSacrificePanel();
         }
         if(!m_sacrificePanel.isPopUp)
         {
            m_sacrificePanel.show();
         }
         m_sacrificePanel.refresh();
      }
      
      public function updateSacrificePanel() : void
      {
         if(m_sacrificePanel)
         {
            m_sacrificePanel.refresh();
         }
      }
      
      public function openAnimation() : void
      {
         if(m_panel)
         {
            m_panel.AnimationStart();
         }
      }
      
      public function openInjectPanel() : void
      {
         if(!m_injectPanel)
         {
            m_injectPanel = new ZhouYuInjectEnergyPanel();
         }
         if(!m_injectPanel.isPopUp)
         {
            m_injectPanel.show();
         }
         m_injectPanel.update();
      }
      
      public function updateInjectPanel() : void
      {
         if(m_injectPanel && m_injectPanel.isPopUp)
         {
            m_injectPanel.update();
         }
         update();
      }
      
      public function updateAnimation() : void
      {
         if(m_injectPanel && m_injectPanel.isPopUp)
         {
            m_injectPanel.AnimationStart();
         }
      }
      
      public function goToNewAdventure(param1:int, param2:Boolean) : void
      {
         if(m_injectPanel && m_injectPanel.isPopUp)
         {
            m_injectPanel.updateAdventure(param1,param2);
         }
      }
      
      public function openCommitMaterialPanel(param1:int) : void
      {
         if(!m_zhouyuCommitPanel)
         {
            m_zhouyuCommitPanel = new ZhouYuCommitPanel();
         }
         m_zhouyuCommitPanel.setData(param1);
         if(!m_zhouyuCommitPanel.isPopUp)
         {
            m_zhouyuCommitPanel.show();
         }
         m_zhouyuCommitPanel.refresh();
      }
      
      public function updateCommitMaterial() : void
      {
         if(m_zhouyuCommitPanel)
         {
            m_zhouyuCommitPanel.refresh();
         }
      }
      
      public function openDiscountPanel() : void
      {
         if(!m_discountPanel)
         {
            m_discountPanel = new ZhouYuActivityDiscount();
         }
         if(!m_discountPanel.isPopUp)
         {
            m_discountPanel.show();
         }
         ZhouYuActivitySend.requestSpecialMallData();
      }
      
      public function updateDiscountPanel() : void
      {
         if(m_discountPanel)
         {
            m_discountPanel.update();
         }
      }
      
      public function openExchangeZhouYuPanel(param1:DongzhuoExchangeData) : void
      {
         if(!m_zhouyuExchangePanel)
         {
            m_zhouyuExchangePanel = new ZhouYuExchangePanel();
         }
         m_zhouyuExchangePanel.setData(param1);
         if(!m_zhouyuExchangePanel.isPopUp)
         {
            m_zhouyuExchangePanel.show();
         }
         m_zhouyuExchangePanel.refresh();
      }
      
      public function refresh(param1:int) : void
      {
      }
      
      private function initCFG() : void
      {
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propWeekCard");
         for each(var _loc2_:Object in _loc1_)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               endTime = _loc2_["EndTime"];
               weekData = _loc2_;
            }
         }
      }
      
      public function receiverData(param1:int, param2:int, param3:int) : void
      {
         num = param1;
         progress = param2;
         isGet = param3;
         update();
      }
      
      public function receiveMaterialData(param1:Array, param2:*) : void
      {
         m_arr = param1;
         m_gotState = param2;
         if(m_panel && m_panel.isPopUp)
         {
            m_panel.updateMaterial();
         }
         update();
      }
      
      public function getPercentStr(param1:Number, param2:Number) : String
      {
         if(param2 <= 0)
         {
            return "0%";
         }
         var _loc3_:Number = int(param1 / param2 * 1000) / 10;
         if(_loc3_ == int(_loc3_))
         {
            return int(_loc3_) + "%";
         }
         return _loc3_.toFixed(1) + "%";
      }
   }
}

