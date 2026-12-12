package ui.exChange
{
   import cfg.Global;
   import flash.display.SimpleButton;
   import flash.utils.Dictionary;
   import module.ModuleWithProgressBar;
   import ui.PopUpControl;
   
   public class ExChangeControl extends ModuleWithProgressBar
   {
      
      private static var m_instance:ExChangeControl;
      
      private var m_selectPanelList:Array;
      
      private var m_inputPanel:ExChangeInput;
      
      private var m_mobilePanel:ExChangeMoilbePanel;
      
      private var m_itemInputPanel:ExchangeItemInput;
      
      private var m_exchangeDic:Dictionary;
      
      private var m_itemExchangeDic:Dictionary;
      
      private var m_exchangeArr:Array;
      
      private var m_explainBtn:SimpleButton;
      
      private var m_typeArr:Array;
      
      private var m_panelType:int = -1;
      
      public function ExChangeControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         init();
      }
      
      public static function getInstance() : ExChangeControl
      {
         if(!m_instance)
         {
            m_instance = new ExChangeControl();
         }
         return m_instance;
      }
      
      public function set typeList(param1:Array) : void
      {
         m_typeArr = param1;
      }
      
      override public function init() : void
      {
         super.init();
         m_barType = 2;
         m_selectPanelList = [];
         initData();
         loadSwf("ExChange_Res");
      }
      
      private function initData() : void
      {
         var _loc4_:Object = null;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         m_exchangeDic = new Dictionary();
         m_exchangeArr = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propExchange");
         for each(_loc4_ in _loc1_)
         {
            if(_loc4_ && !(_loc4_ is String))
            {
               m_exchangeDic[_loc4_["id"]] = _loc4_;
               _loc2_ = int(_loc4_["index"]);
               if(_loc2_ > 0)
               {
                  _loc6_ = _loc2_ / 100;
                  _loc3_ = _loc2_ % 100;
                  if(!m_exchangeArr[_loc6_])
                  {
                     m_exchangeArr[_loc6_] = [];
                  }
                  if(!m_exchangeArr[_loc6_][_loc3_])
                  {
                     m_exchangeArr[_loc6_][_loc3_] = [];
                  }
                  m_exchangeArr[_loc6_][_loc3_].push(_loc4_);
               }
            }
         }
         for each(var _loc7_:Array in m_exchangeArr)
         {
            for each(var _loc5_:Array in _loc7_)
            {
               _loc5_.sortOn("id",16);
            }
         }
         m_itemExchangeDic = new Dictionary();
         m_exchangeArr[999] = [];
         _loc1_ = Global.g_ResourcesManager.getResXMLObject("propItemExchange");
         for each(_loc4_ in _loc1_)
         {
            if(!(_loc4_ is String))
            {
               m_itemExchangeDic[_loc4_["ExchangeID"]] = _loc4_;
               _loc2_ = int(_loc4_["index"]);
               if(_loc2_ > 0)
               {
                  if(!m_exchangeArr[999][_loc2_])
                  {
                     m_exchangeArr[999][_loc2_] = [];
                  }
                  m_exchangeArr[999][_loc2_].push(_loc4_);
               }
            }
         }
      }
      
      public function getExchangeDataLength(param1:int) : int
      {
         if(m_exchangeArr[param1])
         {
            return m_exchangeArr[param1].length;
         }
         return 0;
      }
      
      public function getExchangeDataByIndex(param1:int, param2:int) : Array
      {
         if(m_exchangeArr[param1])
         {
            return m_exchangeArr[param1][param2];
         }
         return null;
      }
      
      public function getExchangeDataById(param1:int) : Object
      {
         return m_exchangeDic[param1];
      }
      
      public function getItemExchangeDataById(param1:int) : Object
      {
         return m_itemExchangeDic[param1];
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         m_inputPanel = new ExChangeInput();
         m_itemInputPanel = new ExchangeItemInput();
         if(m_panelType >= 0)
         {
            if(m_panelType == 10)
            {
               this.openMoilbePanel();
            }
            else
            {
               this.openSelectPanel(m_panelType);
            }
         }
         else
         {
            switch(m_panelType - -4)
            {
               case 0:
                  this.openMoilbePanel();
                  break;
               case 1:
                  this.openItemInputPanel();
                  break;
               case 2:
                  this.openInputPanel();
            }
            m_panelType = -1;
         }
      }
      
      override public function closePanel() : void
      {
         m_panelType = -1;
         super.closePanel();
         if(!m_isComplete)
         {
            return;
         }
         for each(var _loc1_:ExChangeSelect in m_selectPanelList)
         {
            if(_loc1_.isPopUp)
            {
               _loc1_.hide();
            }
         }
      }
      
      public function openSelectPanel(param1:int) : void
      {
         m_panelType = param1;
         if(!m_isComplete)
         {
            if(!m_isLoading)
            {
               init();
            }
            return;
         }
         if(!m_selectPanelList[param1])
         {
            m_selectPanelList[param1] = new ExChangeSelect(param1);
         }
         var _loc2_:ExChangeSelect = m_selectPanelList[param1];
         if(!_loc2_.isPopUp)
         {
            _loc2_.show();
            PopUpControl.centerPopUp(_loc2_);
         }
      }
      
      public function openInputPanel() : void
      {
         if(!m_isComplete)
         {
            m_panelType = -2;
            if(!m_isLoading)
            {
               init();
            }
            return;
         }
         if(!m_inputPanel.isPopUp)
         {
            m_inputPanel.show();
            m_inputPanel.openInit(m_typeArr);
            PopUpControl.centerPopUp(m_inputPanel);
         }
      }
      
      public function openMoilbePanel() : void
      {
         if(!m_isComplete)
         {
            m_panelType = 10;
            if(!m_isLoading)
            {
               init();
            }
            return;
         }
         if(!m_mobilePanel)
         {
            m_mobilePanel = new ExChangeMoilbePanel();
         }
         if(!m_mobilePanel.isPopUp)
         {
            m_mobilePanel.show();
            m_mobilePanel.openInit();
            PopUpControl.centerPopUp(m_mobilePanel);
         }
      }
      
      public function closeInputPanel() : void
      {
         if(m_inputPanel.isPopUp)
         {
            m_inputPanel.hide();
         }
      }
      
      public function openItemInputPanel() : void
      {
         if(!m_isComplete)
         {
            m_panelType = -3;
            if(!m_isLoading)
            {
               init();
            }
            return;
         }
         if(!m_itemInputPanel.isPopUp)
         {
            m_itemInputPanel.show();
            m_itemInputPanel.typeList = m_typeArr;
            PopUpControl.centerPopUp(m_itemInputPanel);
         }
      }
      
      public function closeItemInputPanel() : void
      {
         if(m_itemInputPanel.isPopUp)
         {
            m_itemInputPanel.hide();
         }
      }
   }
}

