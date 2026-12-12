package func.solaTermGiftBag
{
   import cfg.Global;
   import net.protocol.mall.MallSend;
   import ui.topButton.TopButtonControl;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class SolaTermGiftBagControl
   {
      
      private static var m_instance:SolaTermGiftBagControl;
      
      public static var Id:int = 0;
      
      public var mallList:Array;
      
      public var endTime:int;
      
      public var Desc:String;
      
      private var checkData:Boolean;
      
      private var m_panel:SolaTermGiftBagPanel;
      
      private var g_solaTermGiftBagData:Object;
      
      public function SolaTermGiftBagControl()
      {
         super();
         if(m_instance)
         {
            throw "单例";
         }
         initData();
         if(mallList)
         {
            MallSend.sendMallCountData(mallList);
         }
      }
      
      public static function getInstance() : SolaTermGiftBagControl
      {
         if(!m_instance)
         {
            m_instance = new SolaTermGiftBagControl();
         }
         return m_instance;
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new SolaTermGiftBagPanel();
         }
         if(!m_panel.isPopUp)
         {
            m_panel.show();
            initData();
         }
         SolaTermGiftBagSend.sendSolaTermGiftBagStatus();
         if(mallList)
         {
            MallSend.sendMallCountData(mallList);
         }
      }
      
      public function upDate() : void
      {
         if(m_panel)
         {
            m_panel.update();
         }
      }
      
      private function initData() : void
      {
         g_solaTermGiftBagData = Global.g_ResourcesManager.getResXMLObject("propSolaTermGiftBag");
      }
      
      public function getDataById(param1:int) : void
      {
         var _loc7_:Object = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:Array = null;
         var _loc5_:String = null;
         var _loc8_:int = DateManage.getInstance().getTime().time / 1000;
         for each(_loc7_ in g_solaTermGiftBagData)
         {
            if(_loc7_ && !(_loc7_ is String))
            {
               _loc4_ = int(_loc7_["Id"]);
               _loc2_ = int(_loc7_["StartTime"]);
               _loc6_ = int(_loc7_["EndTime"]);
               _loc3_ = StringUtil.extractStringToArray(_loc7_["MallId"]);
               _loc5_ = _loc7_["Des"];
               if(_loc4_ == param1)
               {
                  mallList = _loc3_;
                  Id = _loc4_;
                  endTime = _loc6_ - _loc8_;
                  Desc = _loc5_;
                  return;
               }
            }
         }
      }
      
      public function isOpenSolaTermGiftBag() : Boolean
      {
         if(checkData == false)
         {
            initData();
         }
         if(Id != 0)
         {
            TopButtonControl.getInstance().addDynamicBtn(73);
            return true;
         }
         TopButtonControl.getInstance().removeDynamicButton(73);
         return false;
      }
   }
}

