package control.SoulChoice
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import data.soul.SoulSlotData;
   import flash.events.MouseEvent;
   import func.handBook.ui.soulCollect.HandBookCollectControl;
   import net.protocol.goods.Send;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class SoulSelectPanel extends CommonWindow
   {
      
      private static var GRID_NUM:int = 36;
      
      private var m_textTitle:F_label;
      
      private var m_btnSure:F_button;
      
      private var m_curSoul:F_absGrid;
      
      private var m_gridList:Vector.<F_absGrid>;
      
      private var m_gridInfoList:Vector.<Array>;
      
      private var m_bagNumLabel:F_label;
      
      private var m_prePageBtn:F_button;
      
      private var m_nextPageBtn:F_button;
      
      private var selectId:int;
      
      private var cur_grid:int;
      
      private var m_curPage:int;
      
      private var m_maxPage:int;
      
      private var _descString:Array;
      
      private var m_ballData:PropBaseData;
      
      private var m_prop:PropFitData;
      
      private var m_type:int;
      
      private var m_tage:Boolean;
      
      public function SoulSelectPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:F_absGrid = null;
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_textTitle = new F_label(m_mainView["fla_textTitle"]);
         m_gridList = new Vector.<F_absGrid>();
         m_gridInfoList = new Vector.<Array>();
         _loc1_ = 1;
         while(_loc1_ < 37)
         {
            _loc2_ = new F_absGrid(_loc1_,m_mainView["fla_mcGrid" + _loc1_]);
            _loc2_.funClcik = onSelect;
            m_gridList.push(_loc2_);
            m_gridInfoList.push([]);
            _loc1_++;
         }
         m_prePageBtn = new F_button(m_mainView["fla_btnPrePage"]);
         m_nextPageBtn = new F_button(m_mainView["fla_btnNextPage"]);
         this.m_bagNumLabel = new F_label(m_mainView["fla_textPageNum"]);
         m_curPage = 1;
         m_btnSure = new F_button(m_mainView["fla_btnSure"]);
         m_prePageBtn.addEventListener("click",onPrePageBtnClick);
         m_nextPageBtn.addEventListener("click",onNextPageBtnClick);
         m_btnSure.addEventListener("click",onSure);
         refresh();
      }
      
      private function onNextPageBtnClick(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            selectId = 0;
            if(m_curSoul)
            {
               m_curSoul.setUnSelectEffect();
            }
            refresh();
         }
      }
      
      private function onPrePageBtnClick(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            selectId = 0;
            if(m_curSoul)
            {
               m_curSoul.setUnSelectEffect();
            }
            refresh();
         }
      }
      
      private function onSelect(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         selectId = param2;
         m_curSoul = m_gridList[param1 - 1];
         cur_grid = param1;
         _loc3_ = 0;
         while(_loc3_ < GRID_NUM)
         {
            m_gridList[_loc3_].setUnSelectEffect();
            _loc3_++;
         }
         if(m_curSoul)
         {
            m_curSoul.setSelectEffect();
         }
         m_curSoul.setSelectEffect();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SoulChoicePanel";
         mainViewClass = "SJ_SoulSelectPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         refresh();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         refresh();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         refresh();
      }
      
      override protected function updateWhenHide() : void
      {
         m_curPage = 1;
         selectId = 0;
         cur_grid = 0;
         if(m_curSoul)
         {
            m_curSoul.setUnSelectEffect();
         }
         super.updateWhenHide();
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         var _loc5_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         var _loc6_:PropBaseData = null;
         var _loc4_:Array = null;
         if(m_ballData.id == 18456 && selectId != 0)
         {
            Send.useSoulChoose(SoulChoiceControl.getInstance().currentBallData.index,selectId,0);
         }
         else if(m_ballData.usePanel < 4)
         {
            if(selectId == 0)
            {
               PromptControl.getInstance().autoDestroyText("未选择");
               return;
            }
            _loc2_ = m_ballData.name;
            _loc5_ = "是否确认选择？";
            _loc3_ = new PromptMsgCanCallBack(_loc5_,_loc2_,2,onOk);
            _loc3_.yesLabel = "确定";
            _loc6_ = GameData.g_propList.getProp(selectId);
            if(_loc6_)
            {
               if(m_type > 1)
               {
                  if(SoulChoiceControl.getInstance().currentBallType == 2)
                  {
                     _loc6_.quality = 3;
                  }
                  else
                  {
                     if(m_prop.itemId == 22319 || m_prop.itemId == 22467 || selectId == 6604004 || selectId == 6607004 || m_prop.itemId == 30668)
                     {
                        _loc6_.quality = 5;
                     }
                     else if(m_prop.itemId == 30528 || m_prop.itemId == 30559 || m_prop.itemId == 30581)
                     {
                        _loc6_.quality = 3;
                     }
                     else if(_loc6_.ItemKind2 == 228)
                     {
                        _loc6_.quality = m_prop.quality;
                     }
                     else
                     {
                        _loc6_.quality = 4;
                     }
                     if(m_prop.itemId == 22545)
                     {
                        _loc6_.quality = 6;
                        _loc6_.beastAbility = 20;
                     }
                     if(cur_grid != 0)
                     {
                        _loc4_ = m_gridInfoList[cur_grid - 1];
                        if(_loc4_ && _loc4_.length > 1)
                        {
                           if(_loc6_.ItemKind2 == 211)
                           {
                              if(_loc4_[2] == 5)
                              {
                                 _loc6_.quality = 5;
                              }
                              if(_loc4_[3])
                              {
                                 _loc6_.mentalMethodEntryList = [];
                                 _loc6_.mentalMethodEntryList.push(_loc4_[3]);
                              }
                              if(_loc4_[4])
                              {
                                 _loc6_.mentalMethodEntryList.push(_loc4_[4]);
                              }
                           }
                           else if(_loc4_[3] && _loc6_.ItemKind1 == 24)
                           {
                              _loc6_.treasureLevel = _loc4_[3];
                           }
                           else if(_loc4_[2] && _loc6_.ItemKind2 == 201)
                           {
                              if(_loc4_[2] == 0.98)
                              {
                                 _loc6_.quality = 3;
                              }
                           }
                        }
                     }
                  }
               }
               _loc3_.pustProp(_loc6_);
            }
            PromptWindowControl.getInstance().prompt(_loc3_);
         }
         else
         {
            SoulChoiceControl.getInstance().OpenBatchUsePanel(SoulChoiceControl.getInstance().currentBallData,selectId);
         }
      }
      
      private function onOk() : void
      {
         Send.useSoulChoose(SoulChoiceControl.getInstance().currentBallData.index,selectId,0);
         SoulChoiceControl.getInstance().closeSelectPanel();
         hide();
      }
      
      public function refresh() : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:SoulSlotData = null;
         _loc2_ = 0;
         var _loc4_:PropBaseData = null;
         _loc2_ = 0;
         var _loc3_:Array = null;
         _loc4_ = null;
         if(!m_mainView)
         {
            return;
         }
         m_ballData = SoulChoiceControl.getInstance().currentBallData;
         m_textTitle.text = m_ballData.name;
         m_type = SoulChoiceControl.getInstance().currentBallType;
         m_prop = GameData.g_propList.getProp(m_ballData.id) as PropFitData;
         _descString = [];
         if(m_ballData.id == 18456)
         {
            _loc5_ = HandBookCollectControl.getInstance().getLengthByNation(0);
            m_maxPage = (_loc5_ + GRID_NUM - 1) / GRID_NUM;
            _loc2_ = 0;
            while(_loc2_ < GRID_NUM)
            {
               _loc1_ = HandBookCollectControl.getInstance().getHallChooseDataByNationAndIndex(0,(m_curPage - 1) * GRID_NUM + _loc2_);
               if(_loc1_)
               {
                  m_gridList[_loc2_].addOrUpdateIconByPropId(_loc1_.itemId);
                  m_gridList[_loc2_].visible = true;
               }
               else
               {
                  m_gridList[_loc2_].visible = false;
               }
               _loc2_++;
            }
         }
         else if(m_prop.descString.length == 1)
         {
            m_tage = true;
            _descString = m_prop.descString[0].split(",");
            m_maxPage = (_descString.length + GRID_NUM - 1) / GRID_NUM;
            _loc2_ = 0;
            while(_loc2_ < GRID_NUM)
            {
               _loc4_ = GameData.g_propList.getProp(int(_descString[(m_curPage - 1) * GRID_NUM + _loc2_]));
               if(_loc4_)
               {
                  if(m_type > 1)
                  {
                     if(m_type == 2)
                     {
                        _loc4_.quality = 3;
                     }
                     else
                     {
                        _loc4_.quality = 4;
                     }
                  }
                  m_gridList[_loc2_].addOrUpdateIcon(_loc4_);
                  m_gridInfoList[_loc2_] = _descString;
                  m_gridList[_loc2_].visible = true;
               }
               else
               {
                  m_gridList[_loc2_].visible = false;
               }
               _loc2_++;
            }
         }
         else
         {
            m_tage = false;
            m_maxPage = (m_prop.descString.length + GRID_NUM - 1) / GRID_NUM;
            _loc2_ = 0;
            while(_loc2_ < GRID_NUM)
            {
               if(m_prop.descString[(m_curPage - 1) * GRID_NUM + _loc2_])
               {
                  _loc3_ = m_prop.descString[(m_curPage - 1) * GRID_NUM + _loc2_].split(",");
                  _loc4_ = GameData.g_propList.getProp(_loc3_[0]);
                  _loc4_.curHeapNum = int(_loc3_[1]);
                  if(_loc3_[2] && _loc3_[2] == 1)
                  {
                     _loc4_.quality = 4;
                  }
                  if(m_prop.itemId == 22319 || m_prop.itemId == 22467 || m_prop.itemId == 22527)
                  {
                     _loc4_.quality = 5;
                  }
                  if(_loc4_.ItemKind2 == 211)
                  {
                     if(_loc3_[2] == 5)
                     {
                        _loc4_.quality = 5;
                     }
                     if(_loc3_[3])
                     {
                        _loc4_.mentalMethodEntryList = [];
                        _loc4_.mentalMethodEntryList.push(_loc3_[3]);
                     }
                     if(_loc3_[4])
                     {
                        _loc4_.mentalMethodEntryList.push(_loc3_[4]);
                     }
                  }
                  else if(_loc3_[3] && _loc4_.ItemKind1 == 24)
                  {
                     _loc4_.treasureLevel = _loc3_[3];
                  }
                  if(m_prop.itemId == 22545)
                  {
                     _loc4_.beastAbility = 20;
                     _loc4_.quality = 6;
                  }
                  m_gridList[_loc2_].addOrUpdateIcon(_loc4_);
                  m_gridInfoList[_loc2_] = _loc3_;
                  m_gridList[_loc2_].visible = true;
                  _descString.push([int(_loc3_[0]),int(_loc3_[1])]);
               }
               else
               {
                  m_gridList[_loc2_].visible = false;
               }
               _loc2_++;
            }
         }
         if(m_maxPage <= 0)
         {
            m_maxPage = 1;
         }
         if(m_curPage > m_maxPage)
         {
            m_curPage = m_maxPage;
         }
         this.m_bagNumLabel.text = m_curPage + "/" + m_maxPage;
      }
   }
}

