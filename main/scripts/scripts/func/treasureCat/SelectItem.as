package func.treasureCat
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.checkBox.CheckBoxProxy;
   import uiComponent.grid.F_absGrid;
   
   public class SelectItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_id:int;
      
      private var m_list:Array = [];
      
      private var m_good:Array = [];
      
      private var m_gridReward:F_absGrid;
      
      private var m_btnMnius:SimpleButton;
      
      private var m_btnAdd:SimpleButton;
      
      private var m_txtRewardNum:TextField;
      
      private var m_shopInfoArr:Array;
      
      private var m_selectBoxIndex:int;
      
      private var m_checkboxGroup:MovieClip;
      
      private var m_normal:MovieClip;
      
      private var m_select:MovieClip;
      
      public function SelectItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_gridReward = new F_absGrid(0,m_content["fla_rewardGrid"] as MovieClip);
         m_btnMnius = m_content["fla_btnMinus"];
         m_btnMnius.addEventListener("click",onMnius);
         m_btnAdd = m_content["fla_btnAdd"];
         m_btnAdd.addEventListener("click",onAdd);
         m_txtRewardNum = m_content["fla_txtRewardNum"];
         m_checkboxGroup = m_content["fla_checkBox"] as MovieClip;
         m_checkboxGroup.addEventListener("click",onSelect);
         m_normal = m_checkboxGroup["normal"];
         m_normal.visible = false;
         m_select = m_checkboxGroup["select"];
         m_select.visible = false;
         m_selectBoxIndex = 1;
      }
      
      public function setShow(param1:Boolean = true) : void
      {
         m_content.visible = param1;
      }
      
      private function onSelect(param1:MouseEvent) : void
      {
         m_selectBoxIndex = !m_selectBoxIndex;
         this.addOrCancleSelectList();
      }
      
      private function onMnius(param1:MouseEvent) : void
      {
         TreasureCatSend.requestAdd(m_id,-1);
      }
      
      private function onAdd(param1:MouseEvent) : void
      {
         TreasureCatSend.requestAdd(m_id,1);
      }
      
      public function setData(param1:Array) : void
      {
         m_shopInfoArr = param1;
         m_id = param1[0];
         this.update();
      }
      
      public function update() : void
      {
         var _loc2_:MallData = null;
         if(!m_content)
         {
            return;
         }
         m_list = TreasureCatControl.getInstance().exchangeData;
         m_good = TreasureCatControl.getInstance().m_goodList;
         var _loc1_:Object = m_list[m_id - 1];
         if(_loc1_)
         {
            _loc2_ = MallDataControl.getInstance().getMallDataByIndex(int(_loc1_["MallId"]));
            if(_loc2_ != null)
            {
               m_gridReward.addOrUpdateIconByPropId(_loc2_.prop.id);
               m_gridReward.setForceIconText(_loc2_.curHeapNum);
            }
            m_txtRewardNum.text = m_shopInfoArr[1];
            m_btnAdd.enabled = m_good[m_id] <= int(_loc1_["Limit"]);
            m_selectBoxIndex = m_shopInfoArr[2];
            if(m_selectBoxIndex)
            {
               m_select.visible = true;
               m_normal.visible = false;
            }
            else
            {
               m_select.visible = false;
               m_normal.visible = true;
            }
         }
      }
      
      public function cleanSelected() : void
      {
         var _loc1_:CheckBoxProxy = null;
         for each(_loc1_ in this.m_checkBoxVec)
         {
            _loc1_.select = false;
         }
      }
      
      public function updateAllSelect(param1:int) : void
      {
         m_selectBoxIndex = param1;
         this.update();
      }
      
      public function addOrCancleSelectList() : void
      {
         TreasureCatSend.requestSelect(m_id,m_selectBoxIndex);
      }
   }
}

