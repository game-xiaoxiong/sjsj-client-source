package func.handBook.chooseSoul
{
   import cfg.Global;
   import control.translateAttrCommon.TranslateAttrComonControl;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   import utils.TextFieldUtil;
   
   public class ChooseSoulPanel extends F_window
   {
      
      private static var g_instance:ChooseSoulPanel;
      
      private const ITEM_NUM:int = 36;
      
      private var m_callback:Function;
      
      private var m_items:Vector.<F_absGrid>;
      
      private var m_data:Array;
      
      private var m_specId:String;
      
      private var m_txtLabel:F_label;
      
      private var m_selectIndex:int;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_txtPage:F_label;
      
      private var m_curPage:int;
      
      private var m_maxPage:int;
      
      private var m_txtTip:TextField;
      
      private var m_strTip:String = "";
      
      public function ChooseSoulPanel()
      {
         super();
      }
      
      public static function getInstance() : ChooseSoulPanel
      {
         if(!g_instance)
         {
            g_instance = new ChooseSoulPanel();
         }
         return g_instance;
      }
      
      public function openChooseSoulPanel(param1:Function = null) : void
      {
         m_callback = param1;
         if(!isPopUp)
         {
            this.show();
         }
      }
      
      public function resetData(param1:Array, param2:String, param3:String = "") : void
      {
         m_strTip = param3;
         m_data = param1;
         m_specId = param2;
         this.refresh();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["CommonChooseSoul"];
         m_layer = 10;
         moveable = true;
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_HandBookCollect_Choose_Mc") as MovieClip;
         initName();
         super.createChildren();
         this.refresh();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:F_absGrid = null;
         m_items = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 36)
         {
            _loc2_ = new F_absGrid(_loc1_,m_mainView["fla_mcGrid" + (_loc1_ + 1)] as MovieClip);
            _loc2_.funClcik = onChooseItem;
            m_items.push(_loc2_);
            _loc1_++;
         }
         m_txtLabel = new F_label(m_mainView["fla_textDescribe"] as TextField);
         m_btnPageUp = m_mainView["fla_mcPage"]["fla_btnPageUp"] as SimpleButton;
         m_btnPageDown = m_mainView["fla_mcPage"]["fla_btnPageDown"] as SimpleButton;
         m_txtPage = new F_label(m_mainView["fla_mcPage"]["fla_textPage"] as TextField);
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageDown.addEventListener("click",onPageDown);
         m_curPage = 1;
         m_txtTip = TextFieldUtil.getCenterTextField(16711680,12);
         m_txtTip.text = "";
         m_txtTip.y = 128;
         m_mainView.addChild(m_txtTip);
      }
      
      private function onChooseItem(param1:int, param2:int) : void
      {
         if(param1 == m_selectIndex)
         {
            return;
         }
         var _loc3_:PropBaseData = m_data[param1 + 36 * (m_curPage - 1)] as PropBaseData;
         if(_loc3_ && m_callback != null)
         {
            m_callback(_loc3_);
         }
         TranslateAttrComonControl.getInstance().m_currentItemId = param2;
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            refreshPage();
         }
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            refreshPage();
         }
      }
      
      public function refresh() : void
      {
         if(!m_loadCompleted)
         {
            return;
         }
         m_maxPage = (m_data.length + 36 - 1) / 36;
         if(m_maxPage <= 0)
         {
            m_maxPage = 1;
         }
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
         }
         refreshPage();
         m_txtTip.text = m_strTip;
         m_txtTip.x = (m_mainView.width + 184 - m_txtTip.textWidth) / 2;
      }
      
      private function refreshPage() : void
      {
         var _loc1_:int = 0;
         var _loc2_:PropBaseData = null;
         m_txtPage.text = m_curPage + "/" + m_maxPage;
         m_selectIndex = -1;
         m_txtLabel.visible = false;
         _loc1_ = 0;
         while(_loc1_ < 36)
         {
            _loc2_ = m_data[_loc1_ + (m_curPage - 1) * 36] as PropBaseData;
            m_items[_loc1_].addOrUpdateIcon(_loc2_);
            if(_loc2_ && _loc2_.specId == m_specId)
            {
               m_txtLabel.visible = true;
               m_txtLabel.x = (m_items[_loc1_] as F_absGrid).x + 7;
               m_txtLabel.y = (m_items[_loc1_] as F_absGrid).y + 21;
               m_selectIndex = (m_items[_loc1_] as F_absGrid).gridID;
            }
            if(_loc2_)
            {
               m_items[_loc1_].buttonMode = true;
            }
            else
            {
               m_items[_loc1_].buttonMode = false;
            }
            _loc1_++;
         }
      }
   }
}

