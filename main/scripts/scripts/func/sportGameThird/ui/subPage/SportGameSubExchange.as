package func.sportGameThird.ui.subPage
{
   import cfg.Global;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.sportGameThird.SportGameThirdControl;
   import func.weddingSnow.ui.snowIsland.WeddingExchangeItem;
   import func.yecha.data.YechaExchangeConfigData;
   import ui.commonComponent.CommonPageControl;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class SportGameSubExchange extends CommonSubUI
   {
      
      private var m_txtOwn:TextField;
      
      private var m_txtOwn1:TextField;
      
      private var m_pageControl:CommonPageControl;
      
      private var m_weddingExchangeItem:WeddingExchangeItem;
      
      private var m_grid:F_absGrid;
      
      private var m_mcTitle1:MovieClip;
      
      private var m_mcTitle2:MovieClip;
      
      private var m_mcTitle3:MovieClip;
      
      private var m_mcTitle4:MovieClip;
      
      private var m_mcTitle5:MovieClip;
      
      private var m_mcTitle6:MovieClip;
      
      private var m_rarkItemVec:Vector.<rankActivityListItem>;
      
      private var m_prePageBtn1:F_button;
      
      private var m_nextPageBtn1:F_button;
      
      private var m_bagNumLabel1:F_label;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 1;
      
      private var NUM_COUNT:int = 10;
      
      public function SportGameSubExchange(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:WeddingExchangeItem = null;
         var _loc2_:int = 0;
         var _loc4_:rankActivityListItem = null;
         super.abs_initChildrenName();
         var _loc3_:int = 1;
         m_pageControl = new CommonPageControl(m_content,m_parentPanel,0);
         while(m_content["fla_mcItem" + _loc3_])
         {
            _loc1_ = new WeddingExchangeItem(m_content["fla_mcItem" + _loc3_],m_parentPanel,_loc3_);
            _loc1_.funcData = SportGameThirdControl.getInstance().dataExchange;
            m_pageControl.pushPageItem(_loc1_);
            _loc3_++;
         }
         _loc2_ = 0;
         m_rarkItemVec = new Vector.<rankActivityListItem>();
         _loc2_ = 0;
         while(_loc2_ < NUM_COUNT)
         {
            _loc4_ = new rankActivityListItem(m_content["fla_mcranking" + _loc2_],m_parentPanel);
            m_rarkItemVec.push(_loc4_);
            _loc2_++;
         }
         m_weddingExchangeItem = new WeddingExchangeItem(m_content["fla_mcItem0"],m_parentPanel,0);
         m_weddingExchangeItem.funcData = SportGameThirdControl.getInstance().dataExchange;
         m_txtOwn = m_content["fla_txtOwn"];
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         m_grid.addOrUpdateIconByPropId(30398);
         m_grid.visible = false;
         m_txtOwn1 = m_content["fla_txtOwn1"];
         m_prePageBtn1 = new F_button(m_content["fla_btnPrePage1"]);
         m_nextPageBtn1 = new F_button(m_content["fla_btnNextPage1"]);
         m_prePageBtn1.addEventListener("click",onPrePageBtnClick);
         m_nextPageBtn1.addEventListener("click",onNextPageBtnClick);
         m_bagNumLabel1 = new F_label(m_content["fla_textPageNum1"]);
         m_mcTitle1 = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_32") as MovieClip;
         m_mcTitle1.scaleX = 0.8;
         m_mcTitle1.scaleY = 0.8;
         m_content.addChild(m_mcTitle1);
         m_mcTitle1.x = m_content["fla_mcPosition1"].x - 5;
         m_mcTitle1.y = m_content["fla_mcPosition1"].y - 25;
         m_mcTitle2 = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_33") as MovieClip;
         m_content.addChild(m_mcTitle2);
         m_mcTitle2.x = m_content["fla_mcPosition2"].x - 5;
         m_mcTitle2.y = m_content["fla_mcPosition2"].y - 23;
         m_mcTitle3 = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_34") as MovieClip;
         m_content.addChild(m_mcTitle3);
         m_mcTitle3.x = m_content["fla_mcPosition3"].x - 5;
         m_mcTitle3.y = m_content["fla_mcPosition3"].y - 25;
         m_mcTitle4 = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_35") as MovieClip;
         m_content.addChild(m_mcTitle4);
         m_mcTitle4.x = m_content["fla_mcPosition4"].x - 5;
         m_mcTitle4.y = m_content["fla_mcPosition4"].y - 25;
         m_mcTitle5 = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_36") as MovieClip;
         m_content.addChild(m_mcTitle5);
         m_mcTitle5.x = m_content["fla_mcPosition5"].x;
         m_mcTitle5.y = m_content["fla_mcPosition5"].y - 25;
         m_mcTitle6 = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_37") as MovieClip;
         m_content.addChild(m_mcTitle6);
         m_mcTitle6.x = m_content["fla_mcPosition6"].x - 10;
         m_mcTitle6.y = m_content["fla_mcPosition6"].y - 30;
         m_mcTitle2.scaleX = 0.8;
         m_mcTitle2.scaleY = 0.8;
         m_mcTitle3.scaleX = 0.8;
         m_mcTitle3.scaleY = 0.8;
         m_mcTitle4.scaleX = 0.8;
         m_mcTitle4.scaleY = 0.8;
         m_mcTitle5.scaleX = 0.8;
         m_mcTitle5.scaleY = 0.8;
         m_mcTitle6.scaleX = 0.8;
         m_mcTitle6.scaleY = 0.8;
      }
      
      private function onPrePageBtnClick(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage -= 1;
            abs_update();
         }
      }
      
      private function onNextPageBtnClick(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage += 1;
            abs_update();
         }
      }
      
      override public function abs_addInit() : void
      {
         super.abs_addInit();
      }
      
      override public function abs_removeInit() : void
      {
         super.abs_removeInit();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_className = "SportGameThirdExchange_Mc";
         m_resourceName = "SportGameThirdExchange";
      }
      
      override public function abs_update() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         super.abs_update();
         m_pageControl.dataLength = YechaExchangeConfigData.getInstance().getDicLength();
         m_pageControl.abs_update();
         m_weddingExchangeItem.abs_update();
         m_txtOwn.text = SportGameThirdControl.getInstance().m_wubiNum;
         m_txtOwn1.text = SportGameThirdControl.getInstance().consumeNum.toString();
         var _loc1_:Array = SportGameThirdControl.getInstance().nowRank;
         if(_loc1_)
         {
            m_maxPage = (_loc1_.length + NUM_COUNT - 1) / NUM_COUNT;
         }
         _loc3_ = 0;
         while(_loc3_ < NUM_COUNT)
         {
            _loc2_ = (m_curPage - 1) * NUM_COUNT + _loc3_;
            if(_loc1_ && _loc1_[_loc2_])
            {
               m_rarkItemVec[_loc3_].updateData(_loc2_,_loc1_[_loc2_]);
            }
            else
            {
               m_rarkItemVec[_loc3_].updateData(_loc2_,null);
            }
            _loc3_++;
         }
         this.m_bagNumLabel1.text = m_curPage + " / " + m_maxPage;
      }
   }
}

