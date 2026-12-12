package uiComponent.checkBox
{
   import flash.display.MovieClip;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   
   public class F_checkBoxGroup extends EventDispatcher
   {
      
      private var m_checkBoxVec:Vector.<CheckBoxProxy>;
      
      private var m_selectLimit:int;
      
      private var m_lastChangeIndex:int = 1;
      
      public function F_checkBoxGroup()
      {
         super();
         this.m_checkBoxVec = new Vector.<CheckBoxProxy>();
         this.m_selectLimit = 0;
      }
      
      public function set selectLimit(param1:int) : void
      {
         this.m_selectLimit = param1;
      }
      
      public function selectItem(param1:int) : void
      {
         if(this.m_checkBoxVec.length >= param1)
         {
            this.m_checkBoxVec[param1 - 1].select = true;
            this.m_lastChangeIndex = param1;
            this.recheckBox();
         }
      }
      
      public function unSelectItem(param1:int) : void
      {
         if(this.m_checkBoxVec.length >= param1)
         {
            this.m_checkBoxVec[param1 - 1].select = false;
            this.m_lastChangeIndex = param1;
            this.recheckBox();
         }
      }
      
      public function pushCheckBoxMc(param1:MovieClip) : void
      {
         param1.buttonMode = true;
         var _loc2_:CheckBoxProxy = new CheckBoxProxy(param1,this.m_checkBoxVec.length + 1);
         _loc2_.addEventListener(MouseEvent.CLICK,this.onChangeSelectState);
         _loc2_.select = false;
         this.m_checkBoxVec.push(_loc2_);
      }
      
      public function onChangeSelectState(param1:MouseEvent) : void
      {
         var _loc2_:int = (param1.target as CheckBoxProxy).id;
         this.m_lastChangeIndex = _loc2_;
         this.recheckBox();
         this.dispatchEvent(param1);
      }
      
      public function recheckBox() : void
      {
         var _loc1_:CheckBoxProxy = null;
         var _loc2_:int = 0;
         switch(this.m_selectLimit)
         {
            case 0:
               break;
            case 1:
               if(this.m_checkBoxVec[this.m_lastChangeIndex - 1].select)
               {
                  for each(_loc1_ in this.m_checkBoxVec)
                  {
                     if(_loc1_.id != this.m_lastChangeIndex && _loc1_.select)
                     {
                        _loc1_.select = false;
                     }
                  }
               }
               else
               {
                  _loc2_ = 0;
                  for each(_loc1_ in this.m_checkBoxVec)
                  {
                     if(_loc1_.select)
                     {
                        _loc2_++;
                     }
                  }
                  if(_loc2_ == 0)
                  {
                     this.m_checkBoxVec[this.m_lastChangeIndex - 1].select = true;
                  }
               }
               break;
            default:
               _loc2_ = 0;
               if(this.m_checkBoxVec[this.m_lastChangeIndex - 1].select)
               {
                  for each(_loc1_ in this.m_checkBoxVec)
                  {
                     if(_loc1_.select)
                     {
                        _loc2_++;
                     }
                  }
                  if(_loc2_ > this.m_selectLimit)
                  {
                     this.m_checkBoxVec[this.m_lastChangeIndex - 1].select = false;
                  }
               }
         }
      }
      
      public function getSelectedArr() : Array
      {
         var _loc1_:Array = [];
         var _loc2_:int = 0;
         while(_loc2_ < this.m_checkBoxVec.length)
         {
            if(this.m_checkBoxVec[_loc2_].select)
            {
               _loc1_.push(_loc2_ + 1);
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function firstSelectedItem() : int
      {
         var _loc1_:Array = [];
         var _loc2_:int = 0;
         while(_loc2_ < this.m_checkBoxVec.length)
         {
            if(this.m_checkBoxVec[_loc2_].select)
            {
               return _loc2_ + 1;
            }
            _loc2_++;
         }
         return 0;
      }
      
      public function cleanSelected() : void
      {
         var _loc1_:CheckBoxProxy = null;
         for each(_loc1_ in this.m_checkBoxVec)
         {
            _loc1_.select = false;
         }
      }
      
      public function unEnableSelectItem(param1:int) : void
      {
         if(this.m_checkBoxVec.length >= param1)
         {
            this.m_checkBoxVec[param1 - 1].visible = false;
            this.recheckBox();
         }
      }
      
      public function get lastChangeIndex() : int
      {
         return this.m_lastChangeIndex;
      }
      
      public function enableSelect(param1:Boolean) : void
      {
         var _loc2_:CheckBoxProxy = null;
         for each(_loc2_ in this.m_checkBoxVec)
         {
            _loc2_.enable = param1;
         }
      }
   }
}

