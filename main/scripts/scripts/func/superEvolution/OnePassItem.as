package func.superEvolution
{
   import cfg.Global;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import utils.ColorTool;
   
   public class OnePassItem
   {
      
      private static const PASS_ID_ARR:Array = [[214514,214816,214018],[214504,214806,214008],[214534,214536,214538],[214524,214526,214528],[181572,181582,181592],[181542,181552,181562]];
      
      private var m_soulId:int;
      
      private var m_type:int;
      
      private var m_content:MovieClip;
      
      private var m_mcProgress:MovieClip;
      
      private var m_btnPassVec:Vector.<F_button>;
      
      private var m_mcAvatar:MovieClip;
      
      private var m_bitmap:Bitmap;
      
      public function OnePassItem(param1:MovieClip, param2:int, param3:int)
      {
         var _loc4_:int = 0;
         super();
         m_soulId = param2;
         m_content = param1;
         m_type = param3;
         m_mcAvatar = m_content["fla_mcAcatar"];
         m_bitmap = new Bitmap();
         m_mcProgress = m_content["fla_mcProgress"] as MovieClip;
         m_mcProgress.stop();
         m_btnPassVec = new Vector.<F_button>();
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            m_btnPassVec.push(new F_button(m_content["fla_btnPass" + (_loc4_ + 1)] as SimpleButton));
            m_btnPassVec[_loc4_].addEventListener("click",onClick);
            _loc4_++;
         }
      }
      
      private function onClick(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < m_btnPassVec.length)
         {
            if(m_btnPassVec[_loc3_] == param1.target)
            {
               _loc4_ = _loc3_ + 1;
               PromptControl.getInstance().debugText("点击了pass类型是:" + _loc4_);
               _loc2_ = int(PASS_ID_ARR[m_type - 1][_loc3_]);
               AdventureMapContorl.getInstance().openToPass(_loc2_);
               return;
            }
            _loc3_++;
         }
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:AdventureData = null;
         var _loc3_:Array = PASS_ID_ARR[this.m_type - 1];
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            _loc1_ = AdventureModel.getInstance().getDataById(_loc3_[_loc2_]);
            if(_loc1_.enabled)
            {
               this.m_btnPassVec[_loc2_].enabled = true;
               this.m_mcProgress.gotoAndStop(_loc2_ + 2);
               if(_loc2_ == 2)
               {
                  m_bitmap.filters = [];
               }
            }
            else
            {
               this.m_btnPassVec[_loc2_].enabled = false;
               if(_loc2_ == 2)
               {
                  m_bitmap.filters = ColorTool.FILTER_GREY_COLOR;
               }
            }
            _loc2_++;
         }
         if(this.m_bitmap && this.m_bitmap.parent)
         {
            this.m_bitmap.parent.removeChild(this.m_bitmap);
         }
         m_bitmap.bitmapData = Global.g_ResourcesManager.getResForBitmap("SuperEvolution_Bitmap_" + m_type);
         m_mcAvatar.addChild(m_bitmap);
      }
   }
}

